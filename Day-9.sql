--Your task
--Count the Nice List entries (at any time of day) that were recorded under the badge of an elf who was on leave that day. Return elf and entries, most entries first, then by name.

--Your answer returns 3 rows with the columns elf, entries. Order matters.


--My Solution:

WITH l AS (
SELECT 
  el.elf_id
  , el.from_date
  , el.to_date
  , e.name AS elf
FROM elf_leave el 
LEFT JOIN elves e ON el.elf_id = e.id
)

SELECT 
  l.elf AS elf
  , COUNT(DISTINCT nll.id) as entries
FROM l 
LEFT JOIN nice_list_log nll 
  ON l.elf_id = nll.recorded_by 
  AND date(nll.logged_at) BETWEEN l.from_date AND l.to_date
GROUP BY elf
HAVING entries != 0 
ORDER BY entries DESC, elf;
