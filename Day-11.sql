--Your task
--Find every reindeer whose last flight was before 2026-11-26. Return reindeer and last_flight (the date of that flight), sorted by name.

--Your answer returns 1 row with the columns reindeer, last_flight. Order matters.

--My Solution: 

SELECT 
  r.name as reindeer
  , MAX(f.flown_on) as last_flight
FROM flights f
LEFT JOIN reindeer r ON f.reindeer_id = r.id
GROUP BY reindeer
HAVING last_flight < DATE('2026-11-26')
ORDER BY name
