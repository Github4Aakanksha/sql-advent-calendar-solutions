-- SQL Advent Calendar - Day 13
-- Title: Naughty or Nice Score Extremes
-- Difficulty: easy
--
-- Question:
-- Santa's audit team is reviewing this year's behavior scores to find the extremes — write a query to return the lowest and highest scores recorded on the Naughty or Nice list.
--
-- Santa's audit team is reviewing this year's behavior scores to find the extremes — write a query to return the lowest and highest scores recorded on the Naughty or Nice list.
--

-- Table Schema:
-- Table: behavior_scores
--   record_id: INTEGER
--   child_name: VARCHAR
--   behavior_score: INTEGER
--

-- My Solution:

WITH score_extremes AS (
  SELECT 
    child_name,
    behavior_score,
    MIN(behavior_score) OVER () AS min_score,
    MAX(behavior_score) OVER () AS max_score
  FROM behavior_scores
)
SELECT 
  child_name,
  behavior_score,
  CASE 
    WHEN behavior_score = min_score THEN 'Lowest'
    WHEN behavior_score = max_score THEN 'Highest'
  END AS score_type
FROM score_extremes
WHERE behavior_score = min_score OR behavior_score = max_score
ORDER BY behavior_score;
