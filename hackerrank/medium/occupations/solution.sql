
/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
WITH temp AS(
    SELECT Name,Occupation,ROW_NUMBER() OVER(PARTITION BY OCCUPATION ORDER BY Name) AS row_num
FROM OCCUPATIONS
    )
SELECT MAX(CASE WHEN Occupation='Doctor' THEN NAME END) AS Doctor,
MAX(CASE WHEN Occupation='Professor' THEN NAME END) AS Professor,
MAX(CASE WHEN Occupation='Singer' THEN NAME END) AS Singer,
MAX(CASE WHEN Occupation='Actor' THEN NAME END) AS Actor
FROM temp
GROUP BY row_num
ORDER BY row_num
