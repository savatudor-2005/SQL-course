SELECT 
mov_title,
mov_year,
mov_time,
mov_dt_rel,
mov_rel_country
FROM movie
WHERE mov_rel_country !=
(
SELECT distinct mov_rel_country
FROM movie
WHERE mov_rel_country ='UK'
);

SELECT mov_rel_country
FROM movie
WHERE mov_rel_country != 'UK'