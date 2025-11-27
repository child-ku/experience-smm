package com.essm;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@MapperScan("com.essm.mapper")
@ComponentScan("com.essm")
public class EssmApplication {
    public static void main(String[] args) {
        SpringApplication.run(EssmApplication.class, args);
    }
}