SELECT c.first_name
FROM customer c
JOIN invoice iv ON iv.cus_id = c.cus_id
GROUP BY c.cus_id,c.first_name,c.last_name
ORDER BY SUM(iv.total_spent) DESC ,
		COUNT(iv.total_spent) ASC,
		c.cus_id ASC
LIMIT 1;