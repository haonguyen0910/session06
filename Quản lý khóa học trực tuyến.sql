create table Course(
	id serial primary key,
	title varchar(100),
	instructor varchar(50),
	price numeric(10,2),
	duration int
);

-- Thêm ít nhất 6 khóa học vào bảng
insert into Course(title, instructor, price, duration) values
('SQL Cơ Bản', 'Nguyễn Văn A', 500000, 20),
('SQL Nâng Cao', 'Trần Thị B', 1200000, 40),
('Lập Trình Java', 'Lê Hoàng C', 1800000, 50),
('Web Development', 'Phạm Minh D', 1500000, 35),
('Python Data Analysis', 'Đỗ Thị E', 2000000, 45),
('Demo Khóa Học Miễn Phí', 'Vũ Quang F', 0, 5);

-- Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
update Course set price = price * 1.15 where duration > 30;

-- Xóa khóa học có tên chứa từ khóa “Demo”
delete from Course where title ilike '%Demo%';

-- Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
select * from Course where title ilike '%SQL%';

-- Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
select * from Course where price between 500000 and 2000000 order by price desc limit 3;









