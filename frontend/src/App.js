import { useState } from "react";
import Signup from "./Signup";
import Login from "./Login";
import QuizQuestions from "./QuizQuestions";
import "./Signup.css";
import "./Quizzes.css"; // ✅ import the styling for language choice

function App() {
  const [isLoggedIn, setIsLoggedIn] = useState(false);
  const [page, setPage] = useState("login");
  const [selectedQuizId, setSelectedQuizId] = useState(null);

  if (!isLoggedIn) {
  return (
    <div className="signup-container">
      <h1 className="title">Language web</h1>
      <div className="login-card">
        {page === "signup" && <Signup />}
        {page === "login" && <Login setPage={setPage} setIsLoggedIn={setIsLoggedIn} />}
        <div className="tab-buttons">
          <button onClick={() => setPage("signup")}>Signup</button>
          <button onClick={() => setPage("login")}>Login</button>
        </div>
      </div>
    </div>
  );
}


  // ✅ After login: show language choices or quiz questions
  return selectedQuizId ? (
    <QuizQuestions
      quizId={selectedQuizId}
      onBack={() => setSelectedQuizId(null)}
    />
  ) : (
    <div className="language-choice">
      <h2>🌍 Choose a Language Quiz</h2>
      <div className="language-grid">
        <div className="language-card" onClick={() => setSelectedQuizId(1)}>
          <h3> English</h3>
          <p>Test your English </p>
        </div>
        <div className="language-card" onClick={() => setSelectedQuizId(2)}>
          <h3> Arabic</h3>
          <p>Challenge yourself with Arabic words</p>
        </div>
        <div className="language-card" onClick={() => setSelectedQuizId(3)}>
          <h3> Romanian</h3>
          <p>Learn and test Romanian basics</p>
        </div>
      </div>
    </div>
  );
}

export default App;
