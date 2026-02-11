select COALESCE(u.studentid, c.studentid) as studentid ,c.pname,c.cname
from clubreg c
join userinfo u on (u.studentid = c.studentid OR u.pname = c.pname)
order by COALESCE(u.studentid, c.studentid) DESC

-- COALESCE เพื่อเลือกค่าแรกที่ไม่เป็น NULL