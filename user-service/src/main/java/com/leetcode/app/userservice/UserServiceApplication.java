package com.leetcode.app.userservice;
import io.github.cdimascio.dotenv.Dotenv;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;

@EnableJpaAuditing
@SpringBootApplication
public class UserServiceApplication {

	public static void main(String[] args) {
		Dotenv.configure().ignoreIfMissing().load();
		SpringApplication.run(UserServiceApplication.class, args);
	}

}
