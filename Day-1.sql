--Your task
--List the names of everyone in the Wrapping department, in alphabetical order. Return just name.
--Your answer returns 8 rows with the columns name. Order matters.

--My solution: 

SELECT name 
FROM elves 
WHERE department = "Wrapping"
ORDER BY name;  
