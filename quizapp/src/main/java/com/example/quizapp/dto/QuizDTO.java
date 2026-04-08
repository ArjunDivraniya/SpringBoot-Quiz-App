package com.example.quizapp.dto;

import lombok.*;
import java.time.LocalDateTime;

/**
 * Data Transfer Object for Quiz summaries.
 * Optimized for dashboard displays where primary details are needed without full question lists.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class QuizDTO {
    private Long id;
    private String title;
    private String description;
    private int questionCount;
    private LocalDateTime createdAt;
}
