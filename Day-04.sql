--Your task
--For each toy category, add up the build time of every wished-for toy and return it in hours (minutes ÷ 60). Most hours first, then by category.
--Your answer returns 7 rows with the columns category, hours. Order matters.


--My solution: 

SELECT
  t.category AS category
  , SUM(t.build_minutes) / 60.0 AS hours
FROM wishes AS w 
LEFT JOIN toys AS t ON w.toy_id = t.id
GROUP BY 1
ORDER BY 2 DESC,1;
