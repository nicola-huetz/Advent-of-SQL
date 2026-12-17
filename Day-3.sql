--Your task
--Find the 3 most wished-for toys. Return toy (the toy's name) and wishes (how many wish lists include it), most wishes first. Break ties by toy name.

--Your answer returns 3 rows with the columns toy, wishes. Order matters.


--My solution: 

SELECT
  t.name AS toy
  , COUNT(DISTINCT child_id) AS wishes
FROM wishes AS w
  LEFT JOIN toys AS t ON w.toy_id = t.id
GROUP BY toy_id
ORDER BY wishes DESC, toy
LIMIT 3;

