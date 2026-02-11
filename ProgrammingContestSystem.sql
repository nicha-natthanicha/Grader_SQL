SELECT a.aname , t.tname
FROM task t
NATURAL JOIN submit s
NATURAL JOIN author a
WHERE s.score = 100
GROUP BY a.aid,a.aname,t.tname
HAVING COUNT(DISTINCT s.cid) = (
	SELECT COUNT(DISTINCT s2.cid)
	FROM task t2
	JOIN submit s2 ON s2.tid = t2.tid
	WHERE s2.score =100
	GROUP BY t2.tid
	ORDER BY COUNT(DISTINCT s2.cid) DESC
	LIMIT 1
)
ORDER BY a.aid ASC