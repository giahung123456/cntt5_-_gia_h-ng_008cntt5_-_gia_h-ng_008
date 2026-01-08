-- 11
select e.employee_id, e.full_name , d.department_name
from employee e
join
department d
on e.department_id =d.department_id;

-- 12
select d.department_id, d.department_name, e.employee_id
from department d
left join employee e
on d.department_id = e.department_id;

-- 13

select p.status ,SUM(budget)
from Project p
group by p.status;

-- 14 

select a.employee_id
from assignment a
group by a.employee_id
having count(a.project_id)>=2;

-- 15

select p.project_id, p.project_name, p.budget
from project p
where  p.budget>(
select avg( p.budget)
from project p
)
;

-- 16

select e.full_name,e.email
from employee e
where e.employee_id in(
select a.employee_id
from assignment a
join project p
on p.project_id =a.project_id
where p.project_name='ERP System Upgrade'
)

;

-- 17

select e.full_name ,d.department_name ,p.project_name ,a.role ,a.bonus_amount 
from employee e
join assignment a
on e.employee_id=a.employee_id
join project p
on p.project_id = a.project_id

