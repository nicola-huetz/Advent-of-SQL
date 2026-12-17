--Your task
--Count the children per country. Return country and children, the most children first, then by country name.
--Your answer returns 15 rows with the columns country, children. Order matters.


--My solution: 

SELECT 
country
, COUNT(name) AS children 
FROM children 
GROUP BY country
ORDER BY children DESC, country
