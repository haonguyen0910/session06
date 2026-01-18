create table Customer(
	customer_id serial primary key,
	name varchar(100)
);

create table Orders(
	id serial primary key,
	customer_id int references Customer(customer_id),
	order_date date,
	total_amount numeric(10,2)
);

insert into Customer(name) values
('Nguyễn Văn An'),
('Trần Thị Bình'),
('Lê Hoàng Anh'),
('Phạm Minh Tuấn'),
('Đỗ Thị Lan');

insert into Orders(customer_id, order_date, total_amount) values
(1, '2024-01-10', 5000000),
(1, '2024-03-15', 7000000),
(2, '2024-02-20', 3000000),
(2, '2024-04-05', 9000000),
(3, '2024-05-12', 15000000),
(4, '2024-06-18', 4000000);

-- Hiển thị tên khách hàng và tổng tiền đã mua, sắp xếp theo tổng tiền giảm dần
select c.name, sum(o.total_amount) as total_spent
from Customer c join Orders o on c.customer_id = o.customer_id
group by c.name
order by total_spent desc;

-- Tìm khách hàng có tổng chi tiêu cao nhất (dùng Subquery với MAX)
select c.name, sum(o.total_amount) as total_spent
from Customer c join Orders o on c.customer_id = o.customer_id
group by c.name
having sum(o.total_amount) = (
    select max(total_spent)
    from (
        select sum(o2.total_amount) as total_spent
        from Orders o2
        group by o2.customer_id
    )
);

-- Liệt kê khách hàng chưa từng mua hàng (LEFT JOIN + IS NULL)
select c.name
from Customer c left join Orders o on c.customer_id = o.customer_id
where o.id is null;

-- Hiển thị khách hàng có tổng chi tiêu > trung bình của toàn bộ khách hàng (dùng Subquery trong HAVING)
select c.name, sum(o.total_amount) as total_spent
from Customer c join Orders o on c.customer_id = o.customer_id
group by c.name
having sum(o.total_amount) > (
    select avg(total_per_customer)
    from (
        select sum(o2.total_amount) as total_per_customer
        from Orders o2
        group by o2.customer_id
    )
);

























