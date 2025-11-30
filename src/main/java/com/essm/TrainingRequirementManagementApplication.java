package com.essm;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;

@SpringBootApplication
@ComponentScan(basePackages = "com.essm")
@EntityScan(basePackages = "com.essm.entity")
@EnableJpaRepositories(basePackages = "com.essm.repository")
public class TrainingRequirementManagementApplication {

    public static void main(String[] args) {
        SpringApplication.run(TrainingRequirementManagementApplication.class, args);
    }

}