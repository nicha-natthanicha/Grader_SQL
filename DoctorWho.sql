select dname as mor_name
from doctor
where d_id not in(
	select d_id
	from work_for w
) and dname like 'C%'
order by dage desc, d_id asc