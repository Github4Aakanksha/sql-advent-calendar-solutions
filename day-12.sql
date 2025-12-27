-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

with texts as (
  select u.user_id, u.user_name, date(m.sent_at) as each_date,
  count(DISTINCT(m.message_id)) as num_messages
  from npn_users u
  join npn_messages m on u.user_id = m.sender_id
  group by date(m.sent_at), u.user_id, u.user_name
),
ordered_list as (
  select each_date, user_id, user_name, num_messages, dense_rank() OVER (
  partition by each_date order by num_messages DESC ) as rank_pos
  from texts
  order by num_messages DESC
)

select each_date, user_id, user_name, num_messages
from ordered_list
where rank_pos = 1
order by each_date, user_id;
