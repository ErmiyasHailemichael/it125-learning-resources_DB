USE learn4immigrants;

-- Query 1: JOIN
SELECT r.title AS program, r.category, r.min_age, r.eligible_categories,
       p.name AS provider, p.location
FROM educational_resources r
JOIN providers p ON p.id = r.provider_id
ORDER BY r.category, r.title
LIMIT 4;

-- Query 2: GROUP BY and COUNT
SELECT category,
       COUNT(*) AS programs,
       COUNT(DISTINCT provider_id) AS providers
FROM educational_resources
GROUP BY category
ORDER BY programs DESC;

-- Query 3: Filtering
SELECT r.title AS program, p.name AS provider, p.location
FROM educational_resources r
JOIN providers p ON p.id = r.provider_id
WHERE r.category = 'VOCATIONAL'
  AND r.min_age <= 25
  AND r.eligible_categories LIKE '%ASYLUM_SEEKER%';

-- Query 4: Subquery
SELECT name AS provider, location
FROM providers
WHERE id NOT IN (SELECT provider_id
                 FROM educational_resources
                 WHERE category = 'VOCATIONAL')
ORDER BY name;

-- View
CREATE OR REPLACE VIEW program_directory AS
SELECT r.title AS program, r.category, r.min_age,
       p.name AS provider, p.location
FROM educational_resources r
JOIN providers p ON p.id = r.provider_id;

SELECT program, provider, location
FROM program_directory
WHERE category = 'LANGUAGE';