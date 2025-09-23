package com.app.apigateway;

// import com.app.apigateway.config.JwtConfig; // Remove this import
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
// import org.springframework.boot.context.properties.EnableConfigurationProperties; // Remove this import

@SpringBootApplication
// @EnableConfigurationProperties(JwtConfig.class) // Remove this annotation
public class ApiGatewayApplication {

	public static void main(String[] args) {
		SpringApplication.run(ApiGatewayApplication.class, args);
	}

}
