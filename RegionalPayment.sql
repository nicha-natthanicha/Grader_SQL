SELECT c.postal_code , SUM(ol.o_quantity * p.standard_price) AS total_payment 
FROM customer c
JOIN  ordert o ON c.c_id = o.c_id
JOIN order_line ol ON ol.o_id = o.o_id
JOIN product p ON p.p_id = ol.p_id
GROUP BY c.postal_code
HAVING SUM(ol.o_quantity * p.standard_price)>0
ORDER BY c.postal_code ASC