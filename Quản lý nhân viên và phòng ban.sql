create table Department(
	department_id serial primary key,
	name varchar(50)
);

create table Employee(
	id serial primary key,
	full_name varchar(100),
	department_id int references Department(department_id),
	salary numeric(10,2)
);

insert into Department(name) values
('IT'),
('Kế toán'),
('Nhân sự'),
('Marketing'),
('Bán hàng');

insert into Employee(full_name, department_id, salary) values
('Nguyễn Văn An', 1, 12000000),
('Trần Thị Bình', 1, 15000000),
('Lê Hoàng Anh', 2, 9000000),
('Phạm Minh Tuấn', 2, 11000000),
('Đỗ Thị Lan', 4, 8000000),
('Vũ Quang Hân', 5, 13000000);

-- Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
select e.full_name, d.name AS department_name, e.salary
from Employee e join Department d on e.department_id = d.department_id;

/*Tính lương trung bình của từng phòng ban, hiển thị:
department_name
avg_salary
Gợi ý: dùng GROUP BY và bí danh cột*/
select d.name as department_name, avg(e.salary) as avg_salary
from Department d join Employee e on d.department_id = e.department_id
group by d.name;

-- Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
select d.name as department_name, avg(e.salary) as avg_salary
from Department d join Employee e on d.department_id = e.department_id
group by d.name
having avg(e.salary) > 10000000;

-- Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
select d.name as department_name
from Department d left join Employee e on d.department_id = e.department_id
where e.id is null;

















