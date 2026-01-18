create table Employee(
	id serial primary key,
	full_name varchar(100),
	department varchar(50),
	salary numeric(10,2),
	hire_date date
);

-- Thêm 6 nhân viên mới
insert into Employee(full_name, department, salary, hire_date) values
('Nguyễn Văn An', 'IT', 8000000, '2023-02-15'),
('Trần Thị Bình', 'Kế toán', 7000000, '2022-10-01'),
('Lê Hoàng Anh', 'IT', 9500000, '2023-06-20'),
('Phạm Minh Tuấn', 'Nhân sự', 6000000, '2023-01-10'),
('Đỗ Thị Lan', 'Marketing', 6500000, '2024-03-05'),
('Vũ Quang Hân', 'IT', 5500000, '2023-11-25');

-- Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
update Employee set salary = salary * 1.1 where department = 'IT';

-- Xóa nhân viên có mức lương dưới 6,000,000
delete from Employee where salary < 6000000;

-- Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
select * from Employee where full_name ilike '%An%';

-- Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
select * from Employee where hire_date between '2023-01-01' and '2023-12-31';



