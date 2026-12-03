/*
10. From the following table, write a SQL query 
to find movies that have been reviewed by a 
reviewer and received a rating. 
Group the result set on reviewer’s name, movie 
title. Return reviewer’s name, movie title.
*/
SELECT rev_name,
mov_title
FROM rating r, movie m, reviewer re, rating r2
WHERE r.rev_id = re.rev_id
AND r.mov_id = m.mov_id
AND r.rev_id = r2.rev_id
GROUP BY rev_name, mov_title
HAVING COUNT (*) > 1

