use employeeattrition_problem;
create table employee (
emp_id int primary key,
salary int,
work_hours int,
department varchar(50),
experience int,
attrition varchar(20)
);

insert into employee values
(1,'30000',8,'HR',2,'no'),
(2,'40000',7,'sales',4,'yes'),
(3,'50000',6,'finance',8,'no'),
(4,'70000',5,'marketing',3,'yes'),
(5,'80000',4,'IT',7,'no'),
(6,'90000',9,'analysts',4,'yes');

select attrition,avg(salary)as avg_salary
from employee
group by attrition;

select department,count(*) as total_employees,
sum(case when attrition='yes'then 1 else 0 end)as attrition_count
from employee
group by department;

select attrition ,avg(experience)as avg_experience
from employee
group by attrition;
