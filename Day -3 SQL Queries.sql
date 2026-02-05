create database EmployeeManagementSystemSunFlowerLab;

use EmployeeManagementSystemSunFlowerLab;

create table Departments(
dept_id int primary key identity(1,1),
dept_name varchar(50) not null,
dept_location varchar(50) not null
);

INSERT INTO Departments (dept_name, dept_location) VALUES
('HR', 'Mumbai'),
('IT', 'Pune'),
('Finance', 'Delhi'),
('Marketing', 'Bangalore'),
('Sales', 'Chennai'),
('Operations', 'Hyderabad'),
('Support', 'Noida'),
('R&D', 'Bangalore'),
('Admin', 'Mumbai'),
('Logistics', 'Ahmedabad');

create table Employee(
emp_id int primary key identity(1,1),
first_name varchar(50),
last_name varchar(50),
gender varchar(20) check(gender in ('Male', 'Female')),
hire_date date not null,
salary money check(salary>0),
dept_id int references Departments(dept_id),
manager_ int
);

INSERT INTO Employee (first_name, last_name, gender, hire_date, salary, dept_id, manager_) VALUES
('Rahul', 'Sharma', 'Male', '2022-01-10', 45000, 1, NULL),
('Priya', 'Verma', 'Female', '2021-03-15', 55000, 2, 1),
('Amit', 'Patel', 'Male', '2020-06-20', 60000, 3, 1),
('Sneha', 'Iyer', 'Female', '2019-08-12', 52000, 4, 2),
('Rohit', 'Singh', 'Male', '2023-02-01', 40000, 5, 2),
('Neha', 'Mehta', 'Female', '2022-11-05', 48000, 6, 3),
('Vikas', 'Gupta', 'Male', '2021-07-18', 62000, 7, 3),
('Anjali', 'Nair', 'Female', '2020-09-25', 58000, 8, 4),
('Karan', 'Malhotra', 'Male', '2018-12-30', 70000, 9, NULL),
('Pooja', 'Joshi', 'Female', '2023-05-10', 42000, 10, 5);

create table Projects(
project_id int primary key identity(1,1),
project_name varchar(50) not null,
start_date date not null,
end_date date,
budget money
);

INSERT INTO Projects (project_name, start_date, end_date, budget) VALUES
('Payroll System', '2023-01-01', '2023-06-30', 500000),
('ERP Upgrade', '2022-05-01', '2023-03-31', 1200000),
('Mobile App', '2023-02-15', NULL, 800000),
('Website Revamp', '2022-09-01', '2022-12-31', 300000),
('CRM Tool', '2023-04-01', NULL, 650000),
('Inventory System', '2021-01-10', '2021-11-30', 900000),
('AI Research', '2022-07-01', NULL, 1500000),
('Cloud Migration', '2023-03-01', NULL, 1100000),
('Marketing Campaign', '2022-10-15', '2023-01-15', 400000),
('Support Automation', '2023-06-01', NULL, 350000);

create table EmployeeProject(
emp_proj_id int primary key identity(1,1),
emp_id int references Employee(emp_id),
project_id int references Projects(project_id),
role varchar(50)
);

INSERT INTO EmployeeProject (emp_id, project_id, role) VALUES
(1, 1, 'HR Lead'),
(2, 2, 'Backend Developer'),
(3, 3, 'Finance Analyst'),
(4, 4, 'UI Designer'),
(5, 5, 'Sales Executive'),
(6, 6, 'Operations Manager'),
(7, 7, 'Research Engineer'),
(8, 8, 'Cloud Architect'),
(9, 9, 'Campaign Head'),
(10, 10, 'Automation Tester');


create table AttendanceTable(
attendance_id int primary key identity(1,1),
emp_id int references Employee(emp_id),
date date,
status varchar(20) check(status in ('Present', 'Absent', 'Leave'))
);

INSERT INTO AttendanceTable (emp_id, date, status) VALUES
(1, '2024-01-01', 'Present'),
(2, '2024-01-01', 'Absent'),
(3, '2024-01-01', 'Present'),
(4, '2024-01-01', 'Leave'),
(5, '2024-01-01', 'Present'),
(6, '2024-01-01', 'Present'),
(7, '2024-01-01', 'Absent'),
(8, '2024-01-01', 'Present'),
(9, '2024-01-01', 'Present'),
(10, '2024-01-01', 'Leave');


create table Bonuses(
bonus_id int primary key identity(1,1),
emp_id int references Employee(emp_id),
bonus_amount money
);

INSERT INTO Bonuses (emp_id, bonus_amount) VALUES
(1, 5000),
(2, 8000),
(3, 10000),
(4, 7000),
(5, 4000),
(6, 6000),
(7, 12000),
(8, 9000),
(9, 15000),
(10, 3000);

--Q2
alter table Employee
add email varchar(100);

UPDATE Employee
SET email = first_name + '.' + last_name + '@gmail.com';

--Q6
alter table Employee
add constraint salary_check check(salary >=30000);

--11. Insert a new employee named *Michael Clark*, Male, hire_date = '2023-06-15', salary = 55000, dept_id = 3, manager_id = 3
insert into Employee(first_name, last_name, gender,hire_date, salary, dept_id, manager_) 
values ('Michael', 'Clark', 'Male', '2023-06-15', 55000, 3, 3);


--Insert a new project named *Customer Portal*, start_date = '2023-07-01', budget = 250000.
insert into Projects (project_name, start_date, budget)
values ('Customer Portal', '2023-07-01', 250000);

--Update the salary of all employees in the Finance department by 10%.
update Employee
set salary = salary + (salary*0.10);

--Delete the employee whose emp_id = 8.
delete Employee
where emp_id = 8;

--16. Delete the project named *Payroll System*.
delete Projects
where project_name = 'Payroll System';

--17. Insert a new attendance record for John Doe on '2023-09-05' as *Present*.
insert into AttendanceTable (emp_id, date, status) values
(2, '2023-09-05', 'Present')

--18. Update the budget of the project *E-commerce Platform* by increasing it by 15%.
update Projects
set budget = budget + (budget*0.15)
where project_name = 'E-commerce';

--20. Delete all employees whose salary is less than 42000.
delete from Employee
where salary < 42000

--21. Insert a new department named *Legal* with location *Los Angeles*.
insert into Departments (dept_name, dept_location) values
('Legal', 'Los Angeles')

--22. Update Robert Brown’s salary to 85000.
update Employee
set salary = 85000
where first_name = 'Robert';

--23. Insert an employee directly assigned to the *Data Migration* project with the role *Tester*.
insert into EmployeeProject (emp_id, emp_proj_id, role) values
(5, 2, 'Tester');

--24. Delete all attendance records where the status is *Leave*.
delete AttendanceTable
where status ='Leave'

--25. Transfer Emma Taylor from HR to Marketing department.
update Employee
set dept_id = 4
where first_name = 'Emma' and last_name = 'Taylor';

--26. Write a query to list all employees working in the IT department.
select first_name + last_name as EmployeesName from Employee
where dept_id in (Select dept_id from Departments where dept_name = 'IT');

--27. Write a query to find employees with salary greater than 60000.
select first_name + last_name as EmployeesName, salary from Employee
where salary > 60000;

--28. Write a query to get employees hired after 2020.
select first_name + last_name as EmployeesName, YEAR(hire_date) from Employee
where YEAR(hire_date) > 2020

--29. Display employee names with their hire_date.
select first_name + last_name as EmployeesName, hire_date from Employee;

--30. Write a query to find the top 3 highest-paid employees.
select top 3 first_name + last_name as EmployeesName, salary from Employee
order by salary desc;


alter table Employee
add emp_name as first_name + last_name;

select * from Employee;

--31. List employees whose last name starts with “S”.
select emp_name from Employee
where emp_name like 'S%'

--32. Find employees who do not have any manager assigned.
select emp_name from Employee
where manager_ is null;

--33. Display employees whose salary is between 40000 and 70000.
select * from Employee
where salary between 40000 and 70000;

--34. Get all projects with a budget greater than 200000.
select * from Projects
where budget > 200000

--35. Find employees who joined in the year 2021.
select * from Employee
where YEAR(hire_date) = 2021;

--36. Show employees who earn the maximum salary in the company.
select top 1 emp_name, salary from Employee
order by salary desc;

--37. Write a query to find the youngest employee.
select top 1 emp_name from Employee
order by YEAR(hire_date) asc;

--38. Show all projects which have not ended (end_date is NULL).
select * from Projects
where end_date is null;

--39. Find employees whose first name ends with “a”.
select emp_name from Employee
where first_name like '%a'

--40. Write a query to find employees working in departments located in Boston.
select emp_name from Employee
where dept_id in (select dept_id from Departments where dept_location = 'Boston');

--41. Display employees sorted by hire_date (oldest to newest).
select emp_name, hire_date from Employee
order by YEAR(hire_date) asc;

--44. Display employees whose salary is less than the average company salary.
select emp_name, salary from Employee
where salary < (select AVG(salary) from Employee);

--45. Show all distinct roles from the `EmployeeProjects` table.
select distinct role from EmployeeProject;

--------------------------------JOINS--------------------------
Select * from AttendanceTable;
Select * from Departments
Select * from Employee;
Select * from EmployeeProject;
Select * from Projects;
Select * from Bonuses;

--46. Write a query to list employee names along with their department names.
select e.emp_name, d.dept_name from Employee e
join Departments d
on e.dept_id = d.dept_id;

--47. Write a query to find employee names and their manager names (Self Join).
select e.emp_name, m.emp_name as managerName from Employee e
join Employee m
on e.emp_id = m.manager_

--48. Display employees along with the project name they are working on.
select e.emp_name, p.project_name from Employee e
join EmployeeProject ep
on ep.emp_id = e.emp_id
join Projects p
on p.project_id=ep.project_id;

--49. Show department names along with the number of employees in each department.
select d.dept_name, count(e.emp_id) as totalEmployee from Departments d
join Employee e
on e.dept_id = d.dept_id
group by d.dept_name;

--50. List employees with their project role and project name.
select e.emp_name, ep.role, p.project_name from Employee e
join EmployeeProject ep
on e.emp_id = ep.emp_id
join Projects p
on p.project_id = ep.project_id;

--51. Find employees who are not assigned to any project.
select e.emp_name from Employee e
left join EmployeeProject ep
on e.emp_id = ep.emp_id
where ep.emp_id is null;

--52. Display department names with employees who joined in 2022.
select d.dept_name, e.emp_name, YEAR(e.hire_date) from Departments d
inner join Employee e
on d.dept_id = e.dept_id
AND YEAR(e.hire_date) = 2022;

--53. Show employees with their attendance status on '2023-09-01'.
select e.emp_name, at.status from Employee e
join AttendanceTable at
on e.emp_id = at.emp_id
where at.date = '2023-09-01';

--54. Display project names along with the number of employees assigned.
select p.project_name, COUNT(e.emp_id) from Projects p
join EmployeeProject ep
on ep.project_id = p.project_id
join Employee e
on e.emp_id = ep.emp_id
group by p.project_name

-- 55. Show employees with their salary and department name.
select e.emp_name, e.salary, d.dept_name from Employee e
join Departments d
on e.dept_id = d.dept_id

--56. List all managers with the names of their direct reports.
select m.emp_name as Managers, e.emp_name from Employee m
join Employee e
on m.emp_id = e.manager_;

--58. List employees along with department and manager name in a single query.
select e.emp_name, d.dept_name, m.emp_name as ManagerName from Employee e
join Employee m
on m.emp_id = e.emp_id
join Departments d
on d.dept_id = m.dept_id;

--59. Find employees working under Robert Brown.
select e.emp_name as Employee, m.emp_name as Manager from Employee e
join Employee m
on e.manager_ = m.emp_id
where m.emp_name = 'Robert Brown';

--60. Show project names with budgets and assigned employees.
select p.project_name, p.budget, e.emp_name from Projects p
join EmployeeProject ep
on ep.project_id = p.project_id
join Employee e
on e.emp_id = ep.emp_id;

--61. Display employees and their department even if no department is assigned.
select e.emp_name, d.dept_name from Employee e
left join Departments d
on e.dept_id = d.dept_id;

--Display departments even if they have no employees
select e.emp_name, d.dept_name from Employee e
right join Departments d
on e.emp_id = d.dept_id;

--63. Find employees working on the *Cloud Migration* project.
select e.emp_name, p.project_name from Employee e
join EmployeeProject ep
on e.emp_id = ep.emp_id
join Projects p
on p.project_id = ep.project_id
where p.project_name = 'Cloud Migration';


--65. Display departments with the total salary paid to their employees.
select d.dept_name, SUM(e.salary) as TotalSalary from Employee e
join Departments d
on e.dept_id = d.dept_id
group by d.dept_name;

----------------------Aggregation, Having, Group By-------------------------------
--66. Find the total number of employees.
select count(*) as TotalEmployees from Employee

--67. Count the number of employees in each department.
select count(e.emp_id) as totalEmployee, d.dept_name from Employee e 
join Departments d
on e.dept_id = d.dept_id
group by d.dept_name;

--68. Find the average salary of employees.
select avg(salary) as AverageSalary from Employee

--69. Get the department which has the employee with the maximum salary.
select d.dept_name, max(e.salary) as MaxSalary from Employee e
join Departments d
on d.dept_id = e.dept_id
group by d.dept_name;

--70. Find the minimum and maximum salary per department.
select max(e.salary) as MaxSalary, min(e.salary) as MinSalary, d.dept_name from Employee e
join Departments d
on e.dept_id = d.dept_id
group by d.dept_name;

--71. Find the total project budget across all projects.
select sum(budget) as totalBudget from Projects;

--Count employees reporting to each manager.
Select count(e.emp_id) as totalEmployee, m.emp_name from Employee e
join Employee m
on e.manager_ = m.emp_id
group by m.emp_name;

--74. Get the average salary per department.
select avg(e.salary) as AverageSalary, d.dept_name from Departments d
join Employee e
on d.dept_id = e.dept_id
group by d.dept_name;

--75. Find departments having more than 2 employees.
select	d.dept_name, count(e.emp_id) as totalEmployee from Departments d
join Employee e
on d.dept_id = e.dept_id
group by d.dept_name
having COUNT(e.emp_id)>2;

--76. Get the year-wise count of employees hired.
select count(emp_id) as totalEmployees, YEAR(hire_date) from Employee
group by year(hire_date);

--77. Find the project with the highest budget.
select top 1 max(budget) as maxBudget, project_name from Projects
group by project_name
order by maxBudget desc;

--78. Find the average salary of male and female employees separately.
select AVG(salary) as AverageSalary, gender from Employee
group by gender;

--79. Count how many roles are assigned in the EmployeeProjects table.
select count(role) as totalRoles from EmployeeProject

--80. Find the department with the least employees.
select top 1 d.dept_name, count(e.emp_id) as totalEmployee from Employee e
join Departments d
on d.dept_id = e.dept_id
group by d.dept_name
order by d.dept_name asc;

--81. Calculate the total number of *Present* attendance days per employee.
select count(at.attendance_id) as totalPresentDays,e.emp_name from AttendanceTable at
join Employee e on e.emp_id = at.emp_id
where at.status = 'Present'
group by at.status, e.emp_name

--82. Find the department with the highest average salary.
select top 1 avg(e.salary) as AverageSalary, d.dept_name from Employee e
join Departments d
on d.dept_id = e.dept_id
group by d.dept_name
order by AverageSalary desc;

--83. Get all projects with budget greater than the average budget of all projects.
select budget, project_name from Projects 
where budget > (select AVG(budget) from Projects);

--84. Find employees who are working on more than 1 project.
select e.emp_name, count(ep.project_id) as totalProjects from Employee e
join EmployeeProject ep
on ep.emp_id = e.emp_id
join Projects p
on p.project_id = ep.project_id
group by e.emp_name
having count(ep.project_id) > 1;

--85. Find the employee(s) with the maximum number of project assignments.
select top 1 e.emp_name, count(ep.project_id) as MaximumProjectAssignments from Employee e
join EmployeeProject ep on e.emp_id = ep.emp_id
group by e.emp_name
order by MaximumProjectAssignments desc;
