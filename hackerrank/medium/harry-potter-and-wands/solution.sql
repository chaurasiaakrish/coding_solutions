/*
Enter your query here.
*/
SELECT Wands.id, Wands_Property.age, Wands.coins_needed, Wands.power
FROM Wands
JOIN Wands_Property 
    ON Wands.code = Wands_Property.code
WHERE Wands_Property.is_evil = 0
  AND Wands.coins_needed = (
      SELECT MIN(w2.coins_needed)
      FROM Wands w2
      JOIN Wands_Property wp2 
          ON w2.code = wp2.code
      WHERE wp2.is_evil = 0
        AND wp2.age = Wands_Property.age
        AND w2.power = Wands.power
  )
ORDER BY Wands.power DESC, Wands_Property.age DESC;
