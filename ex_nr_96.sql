SELECT 
mov_title,
mov_year,
CAST(mov_dt_rel AS DATE) AS mov_dt_rel,
(
SELECT dir_fname
FROM director
WHERE dir_id IN (
	SELECT dir_id
	FROM movie_direction AS md
	WHERE md.mov_id = m.mov_id
)
) AS dir_fname,
(
SELECT dir_lname
FROM director
WHERE dir_id IN (
	SELECT dir_id
	FROM movie_direction AS md
	WHERE md.mov_id = m.mov_id
)
) AS dir_lname,
(
SELECT act_lname
FROM actor
WHERE act_id IN (
	SELECT act_id
	FROM movie_cast AS mc 
	WHERE mc.mov_id = m.mov_id
				) 
) AS act_lname,
(
SELECT act_fname
FROM actor
WHERE act_id IN (
	SELECT act_id
	FROM movie_cast AS mc 
	WHERE mc.mov_id = m.mov_id
				) 
) AS act_fname
FROM movie AS m
WHERE mov_id IN (
	SELECT mov_id
	FROM rating
	WHERE rev_id IN (
		SELECT rev_id
		FROM reviewer
		WHERE rev_name =''
					)
);