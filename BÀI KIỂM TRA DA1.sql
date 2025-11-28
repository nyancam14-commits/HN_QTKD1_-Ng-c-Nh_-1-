create database companydb6;
use companydb6;

create table employees(
employee_id int primary key auto_increment,
employee_name varchar(100) not null,
email varchar(100) unique not null,
salary decimal(10,2) check(salary<0),
department varchar(50));

create table projects(
project_id int primary key auto_increment,
project_name varchar(100) not null,
budget decimal(15,2),
start_date date);

create table assignments(
assignment_id int primary key auto_increment,
employee_id int,
project_id int,
hours_worked int default 0,
assignment_date date,
primary key (employee_id, project_id),
foreign key (employee_id) references employees(employ_id),
foreign key (project_id) references projects(project_id));

insert into employees
values
('Nguyen Van An', 'an.nguyen@company.com', 15000000, 'Ky Thuat'),
('Tran Thi Binh', 'binh.tran@company.com', 12000000, 'Ke Toan'),
('Le Van Cuong', 'cuong.le@company.com', 18000000, 'Ky Thuat'),
('Pham Thi Dung', 'dung.pham@company.com', 10000000, 'Nhan Su'),
('Hoang Van Em', 'em.hoang@company.com', 20000000, 'Quan Ly'),
('Do Thi Hoa', 'hoa.do@company.com', 11000000, 'Ke Toan'),
('Vu Van Giang', 'giang.vu@company.com', 14000000, 'Ky Thuat'),
('Bui Thi Hang', 'hang.bui@company.com', 9000000, 'Nhan Su'),
('Ngo Van Hung', 'hung.ngo@company.com', 16000000, 'Marketing'),
('Trinh Thi Khoi', 'khoi.trinh@company.com', 13000000, 'Marketing');

insert into projects
values
('Xay dung Website', 50000000, '2024-01-01'),
('Phat trien App Mobile', 80000000, '2024-02-01'),
('Kiem toan tai chinh', 20000000, '2024-03-01'),
('Tuyen dung nhan su', 5000000, '2024-04-01'),
('Chien luoc kinh doanh', 30000000, '2024-05-01'),
('Bao tri he thong', 15000000, '2024-06-01'),
('Bao cao thue', 10000000, '2024-07-01'),
('Dao tao noi bo', 5000000, '2024-08-01'),
('Quang cao Facebook', 25000000, '2024-09-01'),
('Nghien cuu thi truong', 15000000, '2024-10-01');

insert into assignments
values
(1, 1, 120, '2024-01-05'),
(2, 3, 50, '2024-03-05'),
(3, 2, 150, '2024-02-05'),
(4, 4, 20, '2024-04-05'),
(5, 5, 80, '2024-05-05'),
(6, 7, 40, '2024-07-05'),
(7, 6, 60, '2024-06-05'),
(8, 8, 10, '2024-08-05'),
(9, 9, 100, '2024-09-05'),
(10, 10, 90, '2024-10-05');

-- Cập nhật mức lương (salary) của nhân viên có tên "Nguyen Van An" thành 17000000.
update employees
set salary = '17000000'
where employee_name = 'Nguyen Van An';

-- Cập nhật ngân sách (budget) của dự án "Xay dung Website" gấp đôi giá trị hiện tại.
update projects
set budget *2 
where project_name = 'Xay dung website';

-- Xóa các bản ghi phân công trong bảng Assignments nếu số giờ làm việc (hours_worked) nhỏ hơn hoặc bằng 10.
delete 
from assignments
where hours_worked <=0;

-- Xóa dự án có tên "Dao tao noi bo" khỏi bảng Projects.
delete
from projects
where project_name = 'Dao tao noi bo';

-- Lấy ra danh sách nhân viên thuộc phòng ban (department) là "Ke Toan"
select employee_id, employee_name, email, salary, department
from employees
where department like 'Ke toan';

-- Lấy ra danh sách các dự án có ngân sách (budget) lớn hơn 20,000,000.
select project_id, project_name, budget, start_date
from projects
where budget > '20,000,000';

-- Tìm kiếm các nhân viên có email chứa chữ "company.com".
select employee_id, employee_name, email, salary, department
from employees
where email like '%company.com%';

-- Lấy ra danh sách nhân viên sắp xếp theo lương (salary) giảm dần.
select employee_id, employee_name, email, salary, department
from employees 
order by salary desc;

-- Lấy ra thông tin của 3 dự án mới nhất.
select project_id, project_name, budget, start_date
from projects
order by project_id desc
limit 3;

-- Lấy ra danh sách gồm: Tên nhân viên (employee_name), Phòng ban, Tên dự án (project_name) và Số giờ làm việc.
select employee_name, department, project_name, hours_worked
from employees
join












