package com.example.quizapp.dto;

import lombok.*;

/**
 * Data Transfer Object for user authentication.
 * Used to capture credentials from the login form.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LoginDTO {
    private String username;
    private String password;
}
