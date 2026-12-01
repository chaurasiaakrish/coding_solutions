/*
Enter your query here.
*/
-- SELECT Submissions.hacker_id,Hackers.name 
-- FROM Submissions
-- JOIN Hackers
-- ON Submissions.hacker_id=Hackers.hacker_id
-- JOIN Difficulty
-- ON Submissions.score=Difficulty.score
-- JOIN Challenges
-- ON Submissions.hacker_id=Challenges.hacker_id
-- GROUP BY Submissions.hacker_id,Hackers.name
-- HAVING COUNT(Submissions.challenge_id) > 1
-- ORDER BY COUNT(Submissions.score) DESC , Submissions.hacker_id ASC;


SELECT Submissions.hacker_id, Hackers.name
FROM Submissions
JOIN Hackers
    ON Submissions.hacker_id = Hackers.hacker_id
JOIN Challenges
    ON Submissions.challenge_id = Challenges.challenge_id
JOIN Difficulty
    ON Challenges.difficulty_level = Difficulty.difficulty_level
WHERE Submissions.score = Difficulty.score
GROUP BY Submissions.hacker_id, Hackers.name
HAVING COUNT(Submissions.challenge_id) > 1
ORDER BY COUNT(Submissions.challenge_id) DESC, Submissions.hacker_id ASC;
