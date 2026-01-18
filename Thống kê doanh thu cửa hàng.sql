create table Orders(
	id serial primary key,
	customer_id int,
	order_date date,
	total_amount numeric(10,2)
);

insert into Orders(customer_id, order_date, total_amount) values
(1, '2022-03-15', 12000000),
(2, '2022-07-20', 18000000),
(3, '2022-11-05', 25000000),
(1, '2023-01-10', 8000000),
(2, '2023-04-18', 15000000),
(3, '2023-06-25', 22000000),
(4, '2023-09-12', 12000000),
(1, '2024-02-05', 30000000),
(2, '2024-05-22', 18000000),
(3, '2024-08-14', 25000000),
(4, '2024-11-30', 10000000);


-- Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
select sum(total_amount) as total_revenue, count(*) as total_orders, avg(total_amount) as average_order_value
from Orders;

-- Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
select extract(year from order_date) as order_year, sum(total_amount) as yearly_revenue
from Orders
group by extract(year from order_date)
order by order_year;

-- Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
select extract(year from order_date) as order_year, sum(total_amount) as yearly_revenue
from Orders
group by extract(year from order_date)
having sum(total_amount) > 50000000
order by order_year;

-- Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
select * from Orders order by total_amount desc limit 5;











