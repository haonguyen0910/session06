create table Product(
	product_id serial primary key,
	name varchar(100),
	category varchar(50),
	price numeric(10,2)
);

create table OrderDetail(
	order_detail_id serial primary key,
	order_id int,
	product_id int references Product(product_id),
	quantity int
);

insert into Product(name, category, price) values
('Laptop Dell', 'Điện tử', 15000000),
('Điện thoại Samsung', 'Điện tử', 9000000),
('Tai nghe Sony', 'Điện tử', 3000000),
('Bàn học sinh', 'Nội thất', 5000000),
('Ghế văn phòng', 'Nội thất', 8000000),
('Bình nước giữ nhiệt', 'Gia dụng', 500000);

insert into OrderDetail(order_id, product_id, quantity) values
(1, 1, 2), 
(1, 2, 3),
(2, 1, 1),
(2, 3, 5),
(3, 4, 4),
(3, 5, 2);

-- Tính tổng doanh thu từng sản phẩm, hiển thị product_name, total_sales (SUM(price * quantity))
select p.name as product_name, sum(p.price * od.quantity) as total_sales
from Product p join OrderDetail od on p.product_id = od.product_id
group by p.name;

-- Tính doanh thu trung bình theo từng loại sản phẩm (GROUP BY category)
select p.category as "Loại", avg(p.price * od.quantity) as avg_sales
from Product p join OrderDetail od on p.product_id = od.product_id
group by p.category;

-- Chỉ hiển thị các loại sản phẩm có doanh thu trung bình > 20 triệu (HAVING)
select p.category as "Loại", avg(p.price * od.quantity) as avg_sales
from Product p join OrderDetail od on p.product_id = od.product_id
group by p.category
having avg(p.price * od.quantity) > 20000000;

-- Hiển thị tên sản phẩm có doanh thu cao hơn doanh thu trung bình toàn bộ sản phẩm (dùng Subquery)
select p.name as "Sản phẩm", sum(p.price * od.quantity) as "Doanh thu"
from Product p join OrderDetail od on p.product_id = od.product_id
group by p.name
having sum(p.price * od.quantity) > (
    select avg(total_per_product)
    from (
        select sum(p2.price * od2.quantity) as total_per_product
        from Product p2 join OrderDetail od2 on p2.product_id = od2.product_id
        group by p2.product_id
    )
);

-- Liệt kê toàn bộ sản phẩm và số lượng bán được (nếu có) – kể cả sản phẩm chưa có đơn hàng (LEFT JOIN)
select p.name as product_name, sum(od.quantity) as "Số lượng bán được"
from Product p left join OrderDetail od on p.product_id = od.product_id
group by p.name;
















