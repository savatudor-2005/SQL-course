SELECT 
mov_id,
mov_title,
mov_year
FROM dbo.movie
WHERE mov_title LIKE '%Boogie Nights%'
ORDER BY mov_year ASC