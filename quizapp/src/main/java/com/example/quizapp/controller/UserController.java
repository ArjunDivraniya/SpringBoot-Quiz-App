package com.example.quizapp.controller;

import com.example.quizapp.model.*;
import com.example.quizapp.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.Map;
import java.util.Optional;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private QuizService quizService;

    @Autowired
    private UserService userService;

    @Autowired
    private ResultService resultService;

    @GetMapping("/dashboard")
    public String dashboard(Model model, Authentication authentication) {
        User user = userService.findByUsername(authentication.getName());
        model.addAttribute("quizzes", quizService.getAllQuizzes());
        model.addAttribute("results", resultService.getResultsByUser(user));
        return "user-dashboard";
    }

    @GetMapping("/quiz/attempt/{id}")
    public String attemptQuiz(@PathVariable Long id, Model model, Authentication authentication) {
        User user = userService.findByUsername(authentication.getName());
        Quiz quiz = quizService.getQuizById(id);
        
        Optional<Result> existingResult = resultService.getResultByUserAndQuiz(user, quiz);
        if (existingResult.isPresent()) {
            return "redirect:/user/dashboard?error=already_attempted";
        }
        
        model.addAttribute("quiz", quiz);
        return "attempt-quiz";
    }

    @PostMapping("/quiz/submit/{id}")
    public String submitQuiz(@PathVariable Long id, 
                             @RequestParam Map<String, String> allParams, 
                             Authentication authentication, 
                             Model model) {
        User user = userService.findByUsername(authentication.getName());
        Quiz quiz = quizService.getQuizById(id);
        System.out.println("Submitted Params: " + allParams);
        int score = quizService.calculateScore(id, allParams);
        Result result = new Result();
        result.setUser(user);
        result.setQuiz(quiz);
        result.setScore(score);
        resultService.saveResult(result);
        
        model.addAttribute("score", score);
        model.addAttribute("total", quiz.getQuestions().size());
        model.addAttribute("quiz", quiz);
        return "result";
    }
}
