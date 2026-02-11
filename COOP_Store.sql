with 
	div as(
		select pcategory as pct,count(pid) as num
		from product
		group by pcategory
		order by count(pid) desc
	),
	tt as(
		select pct
		from div
		where num = (select max(num) from div)
	),
	findAVG as(
		select avg(pprice) as avg
		from product
		where pcategory in (select pct from tt)
	)
select c.cname
from customer c
join placement p on p.cid = c.cid
join product pd on pd.pid = p.pid
where pd.pprice > (select avg from findAVG)
group by c.cname
order by c.cname ASC