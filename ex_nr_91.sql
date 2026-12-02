SELECT *
FROM dbo.actor
WHERE act_id IN (SELECT act_id
FROM dbo.movie_cast
WHERE mov_id IN (SELECT mov_id
FROM dbo.movie
WHERE mov_title = 'Annie Hall'));

SELECT act_id
FROM dbo.movie_cast
WHERE mov_id IN (SELECT mov_id
FROM dbo.movie
WHERE mov_title = 'Annie Hall');

SELECT mov_id
FROM dbo.movie
WHERE mov_title = 'Annie Hall'