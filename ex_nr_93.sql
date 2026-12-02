SELECT DISTINCT mov_title
FROM movie
WHERE mov_id NOT IN (
    SELECT mov_id
    FROM Rating
);