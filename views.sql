CREATE VIEW program_directory AS
SELECT r.title AS program, r.category, r.min_age,
       p.name AS provider, p.location
FROM educational_resources r
JOIN providers p ON p.id = r.provider_id;

SELECT program, provider, location
FROM program_directory
WHERE category = 'LANGUAGE';
