create table Customer(
	id serial primary key,
	name varchar(100),
	email varchar(100),
	phone varchar(20),
	points int
);

-- Thêm 7 khách hàng (trong đó có 1 người không có email)
insert into Customer(name, email, phone, points) values
('Nguyễn Văn An', 'an.nguyen@gmail.com', '0901234567', 120),
('Trần Thị Bình', 'binh.tran@gmail.com', '0912345678', 200),
('Lê Hoàng Anh', 'anh.le@gmail.com', '0923456789', 350),
('Phạm Minh Tuấn', 'tuan.pham@gmail.com', '0934567890', 500),
('Đỗ Thị Lan', 'lan.do@gmail.com', '0945678901', 450),
('Vũ Quang Hân', null, '0956789012', 180),
('Hoàng Thị Mai', 'mai.hoang@gmail.com', '0967890123', 300);

-- Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
select distinct name from Customer;

-- Tìm các khách hàng chưa có email (IS NULL)
select * from Customer where email is null;

-- Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
select * from Customer order by points desc limit 3 offset 1;

-- Sắp xếp danh sách khách hàng theo tên giảm dần
select * from Customer order by name desc;



