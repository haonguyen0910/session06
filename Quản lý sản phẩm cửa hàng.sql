create table Product(
	id serial primary key,
	name varchar(100),
	category varchar(50),
	price numeric(10,2),
	stock int
);

-- Thêm 5 sản phẩm vào bảng bằng lệnh INSERT
insert into Product(name, category, price, stock) values
('Laptop Dell', 'Điện tử', 15000000, 10),
('Điện thoại Samsung', 'Điện tử', 9000000, 20),
('Tai nghe Bluetooth', 'Điện tử', 500000, 50),
('Bàn học sinh', 'Nội thất', 2000000, 5),
('Ghế xoay văn phòng', 'Nội thất', 3500000, 8);

-- Hiển thị danh sách toàn bộ sản phẩm
select * from Product;

-- Hiển thị 3 sản phẩm có giá cao nhất
select *
from Product
order by price desc
limit 3;

-- Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
select *
from Product
where category = 'Điện tử' and price < 10000000;

-- Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
select *
from Product
order by stock asc;















