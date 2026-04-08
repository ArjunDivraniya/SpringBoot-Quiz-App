package com.example.quizapp.service;

import com.example.quizapp.model.Result;
import com.example.quizapp.model.User;
import com.example.quizapp.model.Quiz;
import com.example.quizapp.repository.ResultRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ResultService {

    @Autowired
    private ResultRepository resultRepository;

    public Result saveResult(Result result) {
        return resultRepository.save(result);
    }

    public List<Result> getAllResults() {
        return resultRepository.findAll();
    }

    public List<Result> getResultsByUser(User user) {
        return resultRepository.findByUser(user);
    }

    public Optional<Result> getResultByUserAndQuiz(User user, Quiz quiz) {
        return resultRepository.findByUserAndQuiz(user, quiz);
    }
}
