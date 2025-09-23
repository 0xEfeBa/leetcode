package com.app.apigateway.filter;

// import com.app.apigateway.config.JwtConfig; // Remove this import
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import org.springframework.core.env.Environment; // Import Environment
import org.springframework.cloud.gateway.filter.GatewayFilter;
import org.springframework.cloud.gateway.filter.factory.AbstractGatewayFilterFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.server.reactive.ServerHttpRequest;
import org.springframework.http.server.reactive.ServerHttpResponse;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ServerWebExchange;
import reactor.core.publisher.Mono;

import javax.crypto.SecretKey;
import java.util.List;
import java.util.function.Predicate;

@Component
public class JwtAuthFilter extends AbstractGatewayFilterFactory<JwtAuthFilter.Config> {

    // Remove JwtConfig injection
    private final SecretKey secretKey; // Make final and initialize in constructor

    // Modify constructor to inject Environment and initialize secretKey
    public JwtAuthFilter(Environment env) { // Inject Environment
        super(Config.class);
        // Get secret directly from Environment
        String secret = env.getProperty("jwt.secret");
        if (secret == null) {
            throw new IllegalArgumentException("JWT secret not found in environment properties.");
        }
        byte[] keyBytes = Decoders.BASE64URL.decode(secret);
        this.secretKey = Keys.hmacShaKeyFor(keyBytes);
    }

    @Override
    public GatewayFilter apply(Config config) {
        return (exchange, chain) -> {
            ServerHttpRequest request = exchange.getRequest();

            // Public endpoint'leri atla
            final List<String> openApiEndpoints = List.of("/auth/google/callback"); // user-service'teki public endpoint

            Predicate<ServerHttpRequest> isApiSecured = r -> openApiEndpoints.stream()
                    .noneMatch(uri -> r.getURI().getPath().contains(uri));

            if (isApiSecured.test(request)) {
                // Header'da Authorization token var mı kontrol et
                if (!request.getHeaders().containsKey("Authorization")) {
                    ServerHttpResponse response = exchange.getResponse();
                    response.setStatusCode(HttpStatus.UNAUTHORIZED);
                    return response.setComplete();
                }

                String authHeader = request.getHeaders().getOrEmpty("Authorization").get(0);
                if (authHeader != null && authHeader.startsWith("Bearer ")) {
                    authHeader = authHeader.substring(7);
                }

                try {
                    // Token'ı doğrula
                    Claims claims = Jwts.parser()
                            .verifyWith(secretKey)
                            .build()
                            .parseSignedClaims(authHeader)
                            .getPayload();

                    // Kullanıcı ID'sini isteğe ekle
                    exchange.getRequest().mutate().header("X-User-ID", claims.getSubject()).build();

                } catch (Exception e) {
                    ServerHttpResponse response = exchange.getResponse();
                    response.setStatusCode(HttpStatus.UNAUTHORIZED);
                    return response.setComplete();
                }
            }
            return chain.filter(exchange);
        };
    }

    public static class Config {
        // Put the configuration properties for your filter here
    }
}
