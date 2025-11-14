package com.example.SnapCart;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan(basePackages = { "com.example.SnapCart", "com.snapcart" })
@EnableJpaRepositories(basePackages = "com.snapcart.repository")
@EntityScan(basePackages = "com.snapcart.entity")
public class SnapCartApplication {

	public static void main(String[] args) {
		SpringApplication.run(SnapCartApplication.class, args);
	}

}
