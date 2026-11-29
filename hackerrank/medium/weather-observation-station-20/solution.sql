/*
Enter your query here.
*/
WITH ordered_Lat AS(
    SELECT LAT_N,ROW_NUMBER() OVER (ORDER BY LAT_N ASC) AS rn,COUNT(*) OVER ()AS Total_rows
    FROM STATION)
SELECT ROUND(AVG(LAT_N),4)    
FROM ordered_Lat
WHERE rn in (FLOOR((Total_rows+1)/2),CEIL((Total_rows+1)/2))
