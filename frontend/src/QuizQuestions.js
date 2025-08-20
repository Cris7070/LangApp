import React, { useEffect, useState } from "react";
import "./QuizQuestions.css";

function QuizQuestions({ quizId, onBack }) {
  const [questions, setQuestions] = useState([]);
  const [selectedAnswers, setSelectedAnswers] = useState({});
  const [score, setScore] = useState(null);

  useEffect(() => {
    fetch(`http://localhost:8080/api/quizzes/${quizId}/questions`)
      .then((res) => res.json())
      .then((data) => setQuestions(data))
      .catch((err) => console.error("Failed to load questions", err));
  }, [quizId]);

  const handleAnswer = (questionId, answer) => {
    setSelectedAnswers((prev) => ({
      ...prev,
      [questionId]: answer,
    }));
  };

  const handleSubmit = () => {
    let correct = 0;
    questions.forEach((q) => {
      const chosen = selectedAnswers[q.id];
      if (chosen && chosen.correct) correct++;
    });
    setScore(correct);
  };

  return (
    <div className="quiz-page">
      <div className="quiz-container">
        <button className="back-btn" onClick={onBack}>
          🔙 Back to Languages
        </button>
        <h2 className="quiz-title">📝 Quiz</h2>

        {questions.map((q) => (
          <div key={q.id} className="question-card">
            <h3 className="question-text">{q.text}</h3>
            <div className="answers">
              {q.answers.map((a) => {
                const chosen = selectedAnswers[q.id];
                const isSelected = chosen && chosen.id === a.id;

                let className = "answer-btn";
                if (isSelected) className += " selected"; // highlight selected
                if (score !== null) {
                  if (a.correct) className += " correct";
                  else if (isSelected) className += " wrong";
                }

                return (
                  <button
                    key={a.id}
                    className={className}
                    onClick={() => handleAnswer(q.id, a)}
                    disabled={score !== null} // lock after submit
                  >
                    {a.text}
                  </button>
                );
              })}
            </div>
          </div>
        ))}

        <div className="quiz-footer">
          {score === null ? (
            <button className="submit-btn" onClick={handleSubmit}>
              ✅ Submit Answers
            </button>
          ) : (
            <h3 className="score-text">
              🎯 Your Score: {score} / {questions.length}
            </h3>
          )}
        </div>
      </div>
    </div>
  );
}

export default QuizQuestions;
