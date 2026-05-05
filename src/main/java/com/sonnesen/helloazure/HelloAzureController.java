package com.sonnesen.helloazure;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;


@RestController
public class HelloAzureController {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello Azure with Spring Boot!";
    }

}
