--Your task
--Total the cookies per day, and add a 3-day moving average (that day and the two before it). Return day (a DATE), cookies and avg_3d for November 24 to 30, in date order.

--Your answer returns 7 rows with the columns day, cookies, avg_3d. Order matters.

-- My Solution

WITH c as (
select 
  DATE(baked_at) as day, 
  sum(cookies) as cookies, 
  AVG(sum(cookies)) OVER (
        ORDER BY baked_at
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS avg_3d
from cookie_batches cb
group by day
  )

SELECT 
  day, 
  cookies, 
  avg_3d
FROM c
where day > DATE('2026-11-23') and day < DATE('2026-12-01')
