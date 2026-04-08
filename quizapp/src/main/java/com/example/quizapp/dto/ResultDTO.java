package com.example.quizapp.dto;

import lombok.*;
import java.time.LocalDateTime;

/**
 * Data Transfer Object for Quiz Results.
 * Flattens relationships (User, Quiz) into simple strings for easier UI consumption.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ResultDTO {
    private Long id;
    private String username;
    private String quizTitle;
    private int score;
    private int totalQuestions;
    private LocalDateTime attemptedAt;
}
