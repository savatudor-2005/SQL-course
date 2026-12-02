SELECT 
reviewer.rev_name
FROM dbo.reviewer as reviewer
INNER JOIN dbo.rating as rating
ON reviewer.rev_id = rating.rev_id
WHERE rating.rev_stars >= 7
