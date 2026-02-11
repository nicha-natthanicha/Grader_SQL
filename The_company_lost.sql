SELECT EXTRACT(YEAR FROM o.order_date) AS order_year, ROUND(SUM(od.discount*p.unit_price*od.quantity)::numeric,2) as discount_amount 
FROM orders o
JOIN order_details od ON od.oid = o.oid
JOIN products p ON p.pid = od.pid
GROUP BY order_year
ORDER BY order_year DESC