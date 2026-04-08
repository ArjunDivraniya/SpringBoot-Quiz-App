package com.example.quizapp.service;

import com.example.quizapp.model.*;
import com.example.quizapp.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Map;

@Service
public class QuizService {

    @Autowired
    private QuizRepository quizRepository;

    @Autowired
    private ResultRepository resultRepository;

    public List<Quiz> getAllQuizzes() {
        return quizRepository.findAll();
    }

    public Quiz getQuizById(Long id) {
        return quizRepository.findById(id).orElse(null);
    }

    public Quiz saveQuiz(Quiz quiz) {
        if (quiz.getQuestions() != null) {
            for (Question question : quiz.getQuestions()) {
                if (question == null) continue;
                question.setQuiz(quiz);
                if (question.getOptions() != null) {
                    for (Option option : question.getOptions()) {
                        if (option == null) continue;
                        option.setQuestion(question);
                    }
                }
            }
        }
        return quizRepository.save(quiz);
    }

    public void deleteQuiz(Long id) {
        quizRepository.deleteById(id);
    }

    public Quiz saveQuizFromJson(String json) throws Exception {
        com.fasterxml.jackson.databind.ObjectMapper mapper = new com.fasterxml.jackson.databind.ObjectMapper();
        // Ignore JSON properties that don't match the model
        mapper.configure(com.fasterxml.jackson.databind.DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        Quiz quiz = mapper.readValue(json, Quiz.class);
        return saveQuiz(quiz);
    }

    public Quiz updateQuiz(Long id, Quiz updatedQuiz) {
        Quiz existingQuiz = getQuizById(id);
        if (existingQuiz != null) {
            existingQuiz.setTitle(updatedQuiz.getTitle());
            existingQuiz.setDescription(updatedQuiz.getDescription());
            // For simplicity in this version, we clear and re-add questions 
            // to ensure IDs and relationships are fresh
            existingQuiz.getQuestions().clear();
            if (updatedQuiz.getQuestions() != null) {
                for (Question q : updatedQuiz.getQuestions()) {
                    if (q == null) continue;
                    q.setQuiz(existingQuiz);
                    if (q.getOptions() != null) {
                        for (Option o : q.getOptions()) {
                            if (o == null) continue;
                            o.setQuestion(q);
                        }
                    }
                    existingQuiz.getQuestions().add(q);
                }
            }
            return quizRepository.save(existingQuiz);
        }
        return null;
    }

    public int calculateScore(Long quizId, Map<String, String> answers) {
        Quiz quiz = getQuizById(quizId);
        int score = 0;
        System.out.println("--- Calculating Score for Quiz: " + quiz.getTitle() + " ---");
        for (Question question : quiz.getQuestions()) {
            String key = "question_" + question.getId();
            String selectedOptionIdStr = answers.get(key);
            System.out.println("Processing Question ID: " + question.getId() + " | Key: " + key);
            
            if (selectedOptionIdStr != null) {
                Long selectedOptionId = Long.parseLong(selectedOptionIdStr);
                System.out.println("User selected Option ID: " + selectedOptionId);
                
                for (Option option : question.getOptions()) {
                    if (option.getId().equals(selectedOptionId)) {
                        // Safe check for Boolean wrapper
                        if (Boolean.TRUE.equals(option.getIsCorrect())) {
                            score++;
                            System.out.println("CORRECT! (Option ID: " + option.getId() + ")");
                        } else {
                            System.out.println("WRONG. (Option ID: " + option.getId() + " is not correct)");
                        }
                    }
                }
            } else {
                System.out.println("No answer found for this question in the submitted data.");
            }
        }
        System.out.println("Final Score: " + score + " / " + quiz.getQuestions().size());
        return score;
    }
}
