package com.example.langapp.repository;

import com.example.langapp.model.Question;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface QuestionRepository extends JpaRepository<Question, Long> {
    // Custom query method
    List<Question> findByQuizId(Long quizId);
}
