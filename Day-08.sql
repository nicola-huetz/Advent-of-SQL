--Your task
--For the night entries (00:00 to 04:59), count the entries per elf. Return elf (the elf's name) and entries, most entries first, then by name.

--Your answer returns 4 rows with the columns elf, entries. Order matters.

--My solution: 

SELECT 
  e.name AS elf
  , COUNT(DISTINCT logged_at) AS entries
FROM nice_list_log AS n
LEFT JOIN elves AS e ON n.recorded_by = e.id
WHERE TIME(logged_at) < TIME('05:00:00')
GROUP BY elf 
ORDER BY entries DESC, elf
