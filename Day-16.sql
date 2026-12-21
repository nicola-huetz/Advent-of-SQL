--Your task
--Which elves swiped in to the Logistics Bay between 00:00 and 04:59 in November, and on how many different nights? Return elf and nights, most nights first, then by name.

--Your answer returns 3 rows with the columns elf, nights. Order matters.

--My Solution: 

select 
  e.name as elf
  , COUNT(DISTINCT DATE(swiped_at)) filter(WHERE direction = 'in' and TIME(swiped_at) < TIME('05:00') and DATE(swiped_at) < DATE('2026-12-01') and DATE(swiped_at) > DATE('2026-10-31') and door = 'Logistics Bay') as nights
from door_swipes ds
left join elves e on ds.elf_id = e.id
group by elf
having nights > 0
order by nights DESC, elf
