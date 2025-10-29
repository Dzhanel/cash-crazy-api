package com.cashcrazy.api;


import org.springframework.core.SpringVersion;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1")
public class MainController {


    @GetMapping("/")
    public String allAccess() {
        return "Welcome to CashCrazy. Spring version: " + SpringVersion.getVersion();

    }
    
    @GetMapping("/user")
    public String userAccess() {
        return "Logged in successfully";
    }

    @GetMapping("/special")
    public String specialAccess() {
        return "Special access granted";
    }

}