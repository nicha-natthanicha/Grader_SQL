SELECT ddate,pname 
FROM expense
GROUP BY ddate,pname
HAVING sum(amt) >= ALL(
	SELECT SUM(e2.amt)
	FROM expense e2
	WHERE e2.ddate = expense.ddate
	GROUP BY e2.pname
)
ORDER BY ddate,pname