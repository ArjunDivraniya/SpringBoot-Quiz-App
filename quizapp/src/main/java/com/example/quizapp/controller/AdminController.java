package com.example.quizapp.controller;

import com.example.quizapp.model.*;
import com.example.quizapp.service.QuizService;
import com.example.quizapp.service.ResultService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private QuizService quizService;

    @Autowired
    private ResultService resultService;

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("quizzes", quizService.getAllQuizzes());
        return "admin-dashboard";
    }

    @GetMapping("/quiz/create")
    public String createQuizForm(Model model) {
        model.addAttribute("quiz", new Quiz());
        return "create-quiz";
    }

    @PostMapping("/quiz/create")
    public String createQuiz(@ModelAttribute Quiz quiz) {
        System.out.println("Creating Quiz: " + quiz.getTitle());
        if (quiz.getQuestions() != null) {
            System.out.println("Questions received: " + quiz.getQuestions().size());
            for (int i = 0; i < quiz.getQuestions().size(); i++) {
                Question q = quiz.getQuestions().get(i);
                System.out.println("  Q" + (i+1) + ": " + q.getQuestionText());
                if (q.getOptions() != null) {
                    for (int j = 0; j < q.getOptions().size(); j++) {
                        Option o = q.getOptions().get(j);
                        System.out.println("    Opt" + (j+1) + ": " + o.getOptionText() + " | isCorrect: " + o.getIsCorrect());
                    }
                }
            }
        } else {
            System.out.println("CRITICAL: No questions received in the quiz object!");
        }
        // Relationships are handled in the service layer now
        quizService.saveQuiz(quiz);
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/quiz/import")
    public String showImportPage() {
        return "import-quiz";
    }

    @PostMapping("/quiz/import")
    public String importQuiz(@RequestParam("jsonContent") String jsonContent, Model model) {
        try {
            quizService.saveQuizFromJson(jsonContent);
            return "redirect:/admin/dashboard?success=imported";
        } catch (Exception e) {
            model.addAttribute("error", "Failed to import JSON: " + e.getMessage());
            return "import-quiz";
        }
    }

    @GetMapping("/quiz/view/{id}")
    public String viewQuiz(@PathVariable Long id, Model model) {
        Quiz quiz = quizService.getQuizById(id);
        model.addAttribute("quiz", quiz);
        return "view-quiz";
    }

    @GetMapping("/quiz/edit/{id}")
    public String editQuiz(@PathVariable Long id, Model model) {
        Quiz quiz = quizService.getQuizById(id);
        model.addAttribute("quiz", quiz);
        return "edit-quiz";
    }

    @PostMapping("/quiz/update/{id}")
    public String updateQuiz(@PathVariable Long id, @ModelAttribute Quiz quiz) {
        quizService.updateQuiz(id, quiz);
        return "redirect:/admin/dashboard?success=updated";
    }

    @GetMapping("/quiz/delete/{id}")
    public String deleteQuiz(@PathVariable Long id) {
        quizService.deleteQuiz(id);
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/results")
    public String viewResults(Model model) {
        model.addAttribute("results", resultService.getAllResults());
        return "view-results";
    }
}
