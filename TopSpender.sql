SELECT u.name,SUM(o.quantity*p.price) AS total_price
FROM users u
JOIN orders o ON o.user_id = u.id
JOIN products p ON p.id = o.product_id
GROUP BY u.name
ORDER BY SUM(o.quantity*p.price) DESC
LIMIT 1