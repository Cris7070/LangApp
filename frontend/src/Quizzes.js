import React, { useEffect, useState } from "react";
import "./Quizzes.css"; // ✅ make sure this is imported

function Quizzes({ onSelectQuiz }) {
  const [quizzes, setQuizzes] = useState([]);

  useEffect(() => {
    fetch("http://localhost:8080/api/quizzes")
      .then(res => res.json())
      .then(data => setQuizzes(data))
      .catch(err => console.error("Failed to load quizzes", err));
  }, []);

  return (
    <div className="language-choice">
      <h2>Choose a Language Quiz</h2>
      <div className="language-grid">
        {quizzes.map((quiz) => (
          <div
            key={quiz.id}
            className="language-card"
            onClick={() => onSelectQuiz(quiz.id)}
          >
            <h3>{quiz.title}</h3>
            <p>{quiz.description}</p>
          </div>
        ))}
      </div>
    </div>
  );
}

export default Quizzes;
