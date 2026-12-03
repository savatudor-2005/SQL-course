/*
9. From the following tables, write a SQL query to find movies that have been 
reviewed by a reviewer and received a rating. 
Sort the result-set in ascending order by reviewer name, movie title, review Stars. 
Return reviewer name, movie title, review Stars.
*/
SELECT 
(
SELECT mov_title
FROM movie
WHERE movie.mov_id = rating.mov_id
) AS movie_name,
rev_stars,
(
SELECT DISTINCT rev_name
FROM reviewer
WHERE reviewer.rev_id = rating.rev_id
) AS reviewer_name
FROM rating
WHERE rev_stars IS NOT NULL
AND EXISTS (
SELECT rev_name 
FROM reviewer
WHERE reviewer.rev_id = rating.rev_id
AND LTRIM(RTRIM(rev_name)) <> ''
)
ORDER BY reviewer_name,movie_name,rev_stars;