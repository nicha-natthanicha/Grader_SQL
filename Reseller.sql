SELECT p.pname , p.pprice , SUM(ps.quantity_sold) AS total_sales 
FROM product p
JOIN product_sales ps ON ps.pid = p.pid
WHERE ps.sale_date BETWEEN '2022-01-01' AND '2025-01-01'
GROUP BY p.pid, p.pname, p.pprice
HAVING SUM(ps.quantity_sold) <= 100
ORDER BY total_sales DESC, p.pprice ASC , p.pname ASC
LIMIT 3;
