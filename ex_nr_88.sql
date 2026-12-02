SELECT *
FROM dbo.reviewer;

SELECT *
FROM dbo.rating;

SELECT 
rev.rev_name
FROM dbo.reviewer as rev
INNER JOIN dbo.rating as rat
ON rev.rev_id = rat.rev_id
WHERE rat.rev_stars IS NULL 