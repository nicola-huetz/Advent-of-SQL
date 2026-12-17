--Your task
--How many children were nice at the end of November 16 (their score from entries before 2026-11-17 was 0 or more; no entries counts as 0) but are naughty now? Return one row with one column, children.
--Your answer returns 1 row with the columns children.

--My solution: 

WITH before_after AS (
  SELECT
  child_id
  , COALESCE(SUM(points) FILTER (WHERE logged_at < '2026-11-17'), 0) AS before_ 
  , SUM(points) AS after_ 
FROM nice_list_log 
GROUP BY child_id
)

SELECT
   COUNT(DISTINCT child_id) AS children
FROM before_after
WHERE before_ >= 0 AND after_ <0
