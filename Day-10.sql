--Your task
--Total the kilometres each reindeer flew in November 2026. Return reindeer (the name) and km, most first, then by name.

--Your answer returns 8 rows with the columns reindeer, km. Order matters.


--My Solution: 

select 
r.name as reindeer 
, sum(f.km) filter (where date(flown_on) > date('2026-10-31') and date(flown_on) < date('2026-12-01')) as km
from flights f
left join reindeer r on f.reindeer_id = r.id
group by reindeer 
order by km DESC, reindeer
