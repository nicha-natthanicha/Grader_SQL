SELECT * FROM blog
WHERE body ILIKE '%flag{%}%'
ORDER BY bid ASC;