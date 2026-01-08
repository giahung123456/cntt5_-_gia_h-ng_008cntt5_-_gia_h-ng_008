create database hkt1;
use hkt1;

-- 1
create table department(
	department_id varchar(10) primary key ,
    department_name varchar(100) not null unique,
    location VARCHAR(255) not null
    
);
create table employee (
	  employee_id	VARCHAR(10) primary key,
      full_name	VARCHAR(100) not null,
      email	VARCHAR(100) not null unique,
      phone_number	VARCHAR(15) not null unique,
      hire_date	DATE not null,
      department_id	VARCHAR(10) not null ,
      foreign key(department_id) references department(department_id)
);
create table Project (
	 project_id	INT primary key auto_increment,
     project_name	VARCHAR(150) not null,
     budget	DECIMAL(15, 2) not null,
     status enum('Active', 'Completed', 'Pending') 
);

create table Assignment (
  assignment_id	INT primary key auto_increment,
  employee_id	VARCHAR(10) not null,
  project_id	INT not null,
  role  enum('Manager', 'Developer', 'Tester'),
  bonus_amount	DECIMAL(10, 2),
  foreign key(employee_id) references employee(employee_id),
  foreign key(project_id) references project(project_id)
);

-- 2

insert into department 
value
('D001',
'Information Technology',
'Floor 4, Building A'),
('D002',
'Human Resources',
'Floor 2, Building B'),
('D003',
'Finance & Accounting',
'Floor 3, Building A'),
('D004',
'Marketing & Sales',
'Floor 5, Building C'),
('D005',
'Research & Development',
'Floor 6, Building D');

insert into employee 
value
('E001',
'Nguyen Minh Anh',
'anh.nm@company.com',
'0912345678',
'2022-01-15',
'D001'),
('E002',
'Tran Thi Thanh',
'thanh.tt@company.com',
'0923456789',
'2021-05-20',
'D002'),
('E003',
'Pham Hoang Nam',
'nam.ph@company.com',
'0934567890',
'2023-03-10',
'D001'),
('E004',
'Le Thu Thao',
'thao.lt@company.com',
'0945678901',
'2020-11-25',
'D003'),
('E005',
'Vu Duc Cuong',
'cuong.vd@company.com',
'0956789012',
'2024-02-01',
'D005');

insert into Project(project_name,budget,status)
value
('ERP System Upgrade',
500000.00,
'Active'),
('Mobile App Launch',
250000.00,
'Pending'),
('Annual Financial Audit',
100000.00,
'Completed'),
('Market Expansion Asia',
800000.00,
'Active'),
('AI Research Pilot',
150000.00,
'Pending');

insert into Assignment(employee_id,
project_id,
role,
bonus_amount)
value 
('E001',
1,
'Manager',
'2000.00'),
('E003',
1,
'Developer',
'1700.00'),
('E002',
4,
'Developer',
'1500.00'),
('E004',
3,
'Tester',
'1200.00'),
('E005',
5,
'Tester',
'1000.00');

-- 3

update Department 
set location ='"Landmark Tower, HCM City"' where department_id = 'D003';


update project
set budget=budget *1.2 , status ='Active'
where project_id = 1
;

delete from project 
where bonus_amount<1200 and status ='Completed';

