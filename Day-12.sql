--Your task
--Among elves with at least 20 builds, find the 3 with the highest failure rate (failed builds ÷ builds). Return elf, builds and failed, highest rate first, ties by name.

--Your answer returns 3 rows with the columns elf, builds, failed. Order matters.

--My Solution: 

SELECT 
  e.name AS elf 
  , COUNT(DISTINCT b.id) AS builds
  , COUNT(DISTINCT b.id) FILTER (WHERE b.passed_qc = 0) AS failed
FROM builds b
LEFT JOIN elves e ON b.elf_id = e.id
GROUP BY elf 
ORDER BY CAST(failed AS FLOAT) / builds DESC, elf
LIMIT 3
