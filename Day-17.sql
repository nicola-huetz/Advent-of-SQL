--Your task
--The edit nights are the dates with a night entry (00:00 to 04:59) on terminal LOGI-07. Return the elves who swiped in to the Logistics Bay between 00:00 and 04:59 on every edit night: just elf, sorted by name.

--Your answer returns 2 rows with the columns elf. Order matters.

-- My Solution: 

with e as (
  select 
   DISTINCT date(logged_at) as edit_night
  from nice_list_log nll
  where terminal = 'LOGI-07' and TIME(logged_at) < TIME('05:00')
  ), 

s as(  
  select 
  distinct ds.elf_id, 
  e.edit_night
  from e
  inner join door_swipes ds on e.edit_night = DATE(ds.swiped_at)
  where ds.door = 'Logistics Bay' and TIME(swiped_at) < TIME('05:00') and ds.direction = 'in'
)

select 
el.name as elf 
from s
left join elves el on s.elf_id = el.id 
group by elf
HAVING COUNT(elf) = (select count(edit_night) from e)
