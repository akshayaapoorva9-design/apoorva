create table employe(
employe_id int,
employ_name varchar(30),
manager_id int,
manager_name varchar(30),
seniormanager_name varchar(20),
director_name varchar(50)
);
insert into employe
values 
(101,'sandeep',101,'srinu','suppu','suma'),
(102,'srinu',102,'suppu','suma','suma'),
(103,'suppu',103,'srinu','suppu','suma'),
(101,'chinna',101,'srinu','suppu','suma');

select * from employe;

with recursive employe_hirearchy as
(
select 
employe_id,
employ_name,
manager_id,
manager_name,
seniormanager_name,
director_name
from employe
where manager_id=101
union all
select
e.employe_id,
e.employ_name,
e.manager_id,
e.manager_name,
e.seniormanager_name,
e.director_name
from employe e
join employe_hirearchy 
on e.employe_id=employe_hirearchy.manager_id+1
)
select * from employe_hirearchy;