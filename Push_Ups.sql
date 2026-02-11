SELECT u.name
FROM users u
JOIN workout w ON w.ssn = u.ssn
WHERE u.sex = 'F'
  AND u.age BETWEEN 22 AND 60
  AND w.push_count >= 40
ORDER BY w.push_count DESC,u.ssn ASC
LIMIT 5;