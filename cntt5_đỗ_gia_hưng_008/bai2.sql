-- 6
select * 
from project
where budget>300000 and status= 'Active';

-- 7
select full_name, email, phone_number
from employee
where full_name like '%Anh%';

-- 8
select employee_id, full_name, hire_date
from employee
order by hire_date desc,employee_id asc;

-- 9

select * 
from employee
order by hire_date desc,employee_id asc
limit 3
;

-- 10
select employee_id,full_name
from employee
limit 2 offset 1
