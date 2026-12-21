-- Your task
-- For the night entries (00:00 to 04:59), count entries per terminal. Return terminal, location and entries, most entries first, then by terminal.

-- Your answer returns 2 rows with the columns terminal, location, entries. Order matters.

-- My Solution: 

Select 
  nll.terminal as terminal, 
  t.location as location, 
  COUNT(DISTINCT nll.id) as entries 
FROM nice_list_log nll
LEFT JOIN terminals t ON nll.terminal = t.id
GROUP BY terminal, location
  HAVING TIME(nll.logged_at) < TIME('05:00')
Order by entries DESC, terminal;
