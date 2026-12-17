--Your task
--Count the children on each side of the list. Return status ('nice' or 'naughty') and children, sorted by status.

--Your answer returns 2 rows with the columns status, children. Order matters.

--My solution: 

WITH points AS (

SELECT
  child_id, 
  SUM(points) AS total_points
FROM nice_list_log 
GROUP BY 1
  )

SELECT
 CASE
   WHEN total_points < 0 THEN "naughty"
  WHEN total_points >= 0 THEN "nice"
 END AS status
  , COUNT(DISTINCT child_id) AS children
FROM points
GROUP BY status
ORDER BY status

