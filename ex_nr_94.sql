SELECT DISTINCT mov_year
FROM movie
WHERE mov_id IN (
	SELECT mov_id
	FROM rating
	WHERE rev_stars >= 3
)
ORDER BY mov_year ASC