-- Your task
-- List everyone above Holly Frostwhistle in the chain of command. Return name and level (1 = her direct manager, 2 = their manager, and so on), in level order.

-- Your answer returns 3 rows with the columns name, level. Order matters.

-- My Solution: 

WITH RECURSIVE mh AS (
    SELECT
      manager_id,
      1 AS level
    FROM
      elves
    WHERE
      name = "Holly Frostwhistle"
  
    UNION ALL
  
    SELECT
      e.manager_id as manager_id,
      mh.level + 1 AS level
    FROM
      mh
      LEFT JOIN elves e ON mh.manager_id = e.id
    Where e.manager_id IS NOT NULL
  )
SELECT 
  e.name, 
  level
FROM
  mh
  LEFT JOIN elves e ON mh.manager_id = e.id
ORDER BY level
