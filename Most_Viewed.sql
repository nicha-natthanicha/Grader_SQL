SELECT m.mid, m.title, COUNT(c.cid) AS total_views
FROM movie m
JOIN customer c ON c.mid = m.mid
GROUP BY m.mid, m.title
HAVING COUNT(c.cid) = (
  SELECT COUNT(c.cid)
  FROM customer c
  GROUP BY c.mid
  ORDER BY COUNT(c.cid) DESC
  LIMIT 1)
ORDER BY total_views DESC , m.title ASC;
