SELECT DISTINCT pt.name , pt.era,pt.birth_year
FROM poets pt
NATURAL JOIN poems pm
WHERE (pm.written_year BETWEEN 1800 AND 1900) AND
      (pm.lines >= 4) AND
      (LOWER(pm.mood) LIKE 'sad%' OR LOWER(pm.mood) LIKE 'love%') AND
      (LOWER(pm.title) LIKE '%lonely%')
-- GROUP BY pt.name ,  pt.era, pt.birth_year
ORDER BY pt.name ASC , pt.era ASC , pt.birth_year ASC
