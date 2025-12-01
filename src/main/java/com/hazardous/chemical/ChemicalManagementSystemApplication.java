package com.hazardous.chemical;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication
public class ChemicalManagementSystemApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(ChemicalManagementSystemApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(ChemicalManagementSystemApplication.class, args);
    }
}
