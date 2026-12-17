--Your task
--Find the entries made between 00:00 and 04:59, and count them per night. Return night (the date, as a DATE) and entries, in date order.

--Your answer returns 6 rows with the columns night, entries. Order matters.

--My solution: 

SELECT 
  DATE(logged_at) as night
  , SUM(CASE
          WHEN TIME(logged_at) < TIME('05:00:00') THEN 1
          END) AS entries
FROM nice_list_log 
GROUP BY night
HAVING entries > 0
ORDER BY night;
