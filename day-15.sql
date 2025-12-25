-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

SELECT g1.log_date,g1.mischief_score,g1.mischief_score - g2.mischief_score AS daily_change
FROM grinch_mischief_log g1
LEFT JOIN grinch_mischief_log g2
ON g1.log_date = DATE(g2.log_date, '+1 day')
ORDER BY g1.log_date;
