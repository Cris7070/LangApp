import React, { useEffect, useState } from "react";

function QuizPage({ quizId }) {
  const [questions, setQuestions] = useState([]);
  const [currentIndex, setCurrentIndex] = useState(0);
  const [score, setScore] = useState(0);
  const [showResults, setShowResults] = useState(false);

  useEffect(() => {
    fetch(`http://localhost:8080/api/quizzes/${quizId}/questions`)
      .then(res => res.json())
      .then(data => setQuestions(data))
      .catch(err => console.error("Failed to load questions", err));
  }, [quizId]);

  const handleAnswerClick = (isCorrect) => {
    if (isCorrect) {
      setScore(score + 1);
    }

    const nextIndex = currentIndex + 1;
    if (nextIndex < questions.length) {
      setCurrentIndex(nextIndex);
    } else {
      setShowResults(true);
    }
  };

  if (questions.length === 0) {
    return <p>Loading questions...</p>;
  }

  if (showResults) {
    return (
      <div>
        <h2>Quiz Finished!</h2>
        <p>
          You scored {score} out of {questions.length}
        </p>
      </div>
    );
  }

  const currentQuestion = questions[currentIndex];

  return (
    <div>
      <h2>Question {currentIndex + 1} of {questions.length}</h2>
      <h3>{currentQuestion.text}</h3>
      <ul style={{ listStyleType: "none", padding: 0 }}>
        {currentQuestion.answers.map(a => (
          <li key={a.id}>
            <button
              onClick={() => handleAnswerClick(a.correct)}
              style={{
                margin: "5px",
                padding: "10px 20px",
                borderRadius: "8px",
                cursor: "pointer"
              }}
            >
              {a.text}
            </button>
          </li>
        ))}
      </ul>
    </div>
  );
}

export default QuizPage;
