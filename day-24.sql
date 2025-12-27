-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

with completed_goals as (
  select user_id, user_type, count(DISTINCT(goal_id)) as total_goals
  from user_goals
  where goal_status = 'Completed'
  group by user_type, user_id
)
select user_type, avg(total_goals) as avg_completed_goals
from completed_goals
group by user_type
order by avg_completed_goals DESC ;
