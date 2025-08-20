package com.example.langapp.controller;

import com.example.langapp.model.Question;
import com.example.langapp.repository.QuestionRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/quizzes")
public class QuizQuestionController {

    private final QuestionRepository questionRepository;

    public QuizQuestionController(QuestionRepository questionRepository) {
        this.questionRepository = questionRepository;
    }

    // ✅ Get all questions for a specific quiz
    @GetMapping("/{quizId}/questions")
    public List<Question> getQuestionsByQuiz(@PathVariable Long quizId) {
        return questionRepository.findByQuizId(quizId);
    }
}
