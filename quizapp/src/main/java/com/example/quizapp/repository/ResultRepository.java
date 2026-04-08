package com.example.quizapp.repository;

import com.example.quizapp.model.Result;
import com.example.quizapp.model.User;
import com.example.quizapp.model.Quiz;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;
import java.util.List;

public interface ResultRepository extends JpaRepository<Result, Long> {
    Optional<Result> findByUserAndQuiz(User user, Quiz quiz);
    List<Result> findByUser(User user);
}
