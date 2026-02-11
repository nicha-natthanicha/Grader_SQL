SELECT c.name, SUM(o.amount * d.price) as total
from orders o
join customers c on c.id = o.c_id
join desserts d on d.id = o.d_id
GROUP BY c.name,o.c_id
HAVING SUM(o.amount * d.price) = (
	SELECT SUM(o1.amount * d1.price)
	FROM orders o1
	JOIN desserts d1 on d1.id=o1.d_id
	GROUP BY o1.c_id
    ORDER BY SUM(o1.amount*d1.price) DESC
    LIMIT 1
)
ORDER BY o.c_id
LIMIT 1