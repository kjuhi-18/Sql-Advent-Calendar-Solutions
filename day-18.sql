-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

SELECT
    d.subject,
    MIN(CASE WHEN d.quiz_date = f.first_date THEN d.score END) AS first_score,
    MIN(CASE WHEN d.quiz_date = l.last_date THEN d.score END) AS last_score
FROM daily_quiz_scores d
JOIN (
    SELECT subject, MIN(quiz_date) AS first_date
    FROM daily_quiz_scores
    GROUP BY subject
) f ON d.subject = f.subject
JOIN (
    SELECT subject, MAX(quiz_date) AS last_date
    FROM daily_quiz_scores
    GROUP BY subject
) l ON d.subject = l.subject
GROUP BY d.subject;
