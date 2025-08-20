TRUNCATE TABLE answers RESTART IDENTITY CASCADE;
TRUNCATE TABLE questions RESTART IDENTITY CASCADE;
TRUNCATE TABLE quizzes RESTART IDENTITY CASCADE;
TRUNCATE TABLE languages RESTART IDENTITY CASCADE;

INSERT INTO languages (id, name) VALUES (1, 'English') ON CONFLICT DO NOTHING;
INSERT INTO languages (id, name) VALUES (2, 'Arabic')  ON CONFLICT DO NOTHING;
INSERT INTO languages (id, name) VALUES (3, 'Romanian') ON CONFLICT DO NOTHING;

-- =====================
-- Insert Quizzes
-- =====================
INSERT INTO quizzes (id, title, description, language_id) 
VALUES (1, 'English Basics', 'Learn basic English words', 1) ON CONFLICT (id) DO NOTHING;

INSERT INTO quizzes (id, title, description, language_id) 
VALUES (2, 'Arabic Basics', 'تعلم الكلمات العربية الأساسية', 2) ON CONFLICT (id) DO NOTHING;

INSERT INTO quizzes (id, title, description, language_id) 
VALUES (3, 'Romanian Basics', 'Învățați cuvinte românești de bază', 3) ON CONFLICT (id) DO NOTHING;

-- =====================
-- Insert Questions + Answers
-- =====================

-- ENGLISH QUIZ (id=1)
INSERT INTO questions (id, text, quiz_id) VALUES (1, 'What is the English word for "كتاب"?', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(1, 'Book', TRUE, 1),
(2, 'Car', FALSE, 1),
(3, 'House', FALSE, 1) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (2, 'What is the English word for "بيت"?', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(4, 'House', TRUE, 2),
(5, 'Sun', FALSE, 2),
(6, 'Table', FALSE, 2) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (3, 'What is the English word for "ماء"?', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(7, 'Water', TRUE, 3),
(8, 'Book', FALSE, 3),
(9, 'Car', FALSE, 3) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (4, 'What is the English word for "شمس"?', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(10, 'Sun', TRUE, 4),
(11, 'Door', FALSE, 4),
(12, 'Book', FALSE, 4) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (5, 'What is the English word for "باب"?', 1) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(13, 'Door', TRUE, 5),
(14, 'Water', FALSE, 5),
(15, 'Car', FALSE, 5) ON CONFLICT (id) DO NOTHING;


-- ARABIC QUIZ (id=2)
INSERT INTO questions (id, text, quiz_id) VALUES (6, 'What is the Arabic word for "Book"?', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(16, 'كتاب', TRUE, 6),
(17, 'سيارة', FALSE, 6),
(18, 'بيت', FALSE, 6) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (7, 'What is the Arabic word for "House"?', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(19, 'بيت', TRUE, 7),
(20, 'شمس', FALSE, 7),
(21, 'ماء', FALSE, 7) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (8, 'What is the Arabic word for "Car"?', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(22, 'سيارة', TRUE, 8),
(23, 'باب', FALSE, 8),
(24, 'شمس', FALSE, 8) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (9, 'What is the Arabic word for "Water"?', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(25, 'ماء', TRUE, 9),
(26, 'باب', FALSE, 9),
(27, 'شمس', FALSE, 9) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (10, 'What is the Arabic word for "Sun"?', 2) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(28, 'شمس', TRUE, 10),
(29, 'ماء', FALSE, 10),
(30, 'كتاب', FALSE, 10) ON CONFLICT (id) DO NOTHING;


-- ROMANIAN QUIZ (id=3)
INSERT INTO questions (id, text, quiz_id) VALUES (11, 'What is the Romanian word for "Book"?', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(31, 'Carte', TRUE, 11),
(32, 'Masă', FALSE, 11),
(33, 'Apă', FALSE, 11) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (12, 'What is the Romanian word for "House"?', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(34, 'Casă', TRUE, 12),
(35, 'Ușă', FALSE, 12),
(36, 'Carte', FALSE, 12) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (13, 'What is the Romanian word for "Water"?', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(37, 'Apă', TRUE, 13),
(38, 'Masă', FALSE, 13),
(39, 'Soare', FALSE, 13) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (14, 'What is the Romanian word for "Sun"?', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(40, 'Soare', TRUE, 14),
(41, 'Carte', FALSE, 14),
(42, 'Casă', FALSE, 14) ON CONFLICT (id) DO NOTHING;

INSERT INTO questions (id, text, quiz_id) VALUES (15, 'What is the Romanian word for "Door"?', 3) ON CONFLICT (id) DO NOTHING;
INSERT INTO answers (id, text, correct, question_id) VALUES 
(43, 'Ușă', TRUE, 15),
(44, 'Masă', FALSE, 15),
(45, 'Apă', FALSE, 15) ON CONFLICT (id) DO NOTHING;
