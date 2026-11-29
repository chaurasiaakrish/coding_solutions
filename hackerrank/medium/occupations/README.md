# Occupations

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

[Pivot](https://en.wikipedia.org/wiki/Pivot_table) the *Occupation* column in **OCCUPATIONS** so that each *Name* is sorted alphabetically and displayed underneath its corresponding *Occupation*. The output should consist of four columns (*Doctor*, *Professor*, *Singer*, and *Actor*) in that specific order, with their respective names listed alphabetically under each column.

**Note:** Print **NULL** when there are no more names corresponding to an occupation.


**Input Format**

The **OCCUPATIONS** table is described as follows:

<img src="https://s3.amazonaws.com/hr-challenge-images/12889/1443816414-2a465532e7-1.png" />

*Occupation* will only contain one of the following values: **Doctor**, **Professor**, **Singer** or **Actor**.

**Constraints**

 

**Output Format**

## Solution

**Language:** SQL  
**Runtime:** N/A  
**Memory:** N/A  
**Submitted:** 2026-11-29T10:17:05.432Z  

```sql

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

```

---

[View on HackerRank](https://www.hackerrank.com/challenges/occupations/problem)