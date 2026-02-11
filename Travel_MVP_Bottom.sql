with newtb as (
	select d.ddate,p.pname, coalesce(sum(e.amt),0) as total
	from (select distinct ddate from expense) d
	cross join (select distinct pname from expense) p
	left join expense e on d.ddate = e.ddate and p.pname = e.pname
	group by d.ddate,p.pname
)
select ddate ,pname
from newtb tb
where total = (
	select min(total) 
	from newtb subTb
	where subTb.ddate = tb.ddate
)
order by ddate,pname;