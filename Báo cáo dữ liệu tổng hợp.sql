create table OldCustomers(
	old_customer_id serial primary key,
	name varchar(100),
	city varchar(50)
);

create table NewCustomers(
	new_customer_id serial primary key,
	name varchar(100),
	city varchar(50)
);

insert into OldCustomers(name, city) values
('Nguyễn Văn An', 'Hà Nội'),
('Trần Thị Bình', 'TP.HCM'),
('Lê Hoàng Anh', 'Đà Nẵng'),
('Phạm Minh Tuấn', 'Hà Nội'),
('Đỗ Thị Lan', 'Cần Thơ');

insert into NewCustomers(name, city) values
('Nguyễn Văn An', 'Hà Nội'),
('Hoàng Thị Mai', 'TP.HCM'),
('Lê Hoàng Anh', 'Đà Nẵng'),
('Vũ Quang Hân', 'Hà Nội'),
('Trần Quốc Bảo', 'Hải Phòng');

-- Lấy danh sách tất cả khách hàng (cũ + mới) không trùng lặp (UNION)
select name, city from OldCustomers
union
select name, city from NewCustomers;

-- Tìm khách hàng vừa thuộc bảng OldCustomers vừa thuộc bảng NewCustomers (INTERSECT)
select name, city from OldCustomers
intersect
select name, city from NewCustomers;

-- Tính số lượng khách hàng ở từng thành phố (dùng GROUP BY city)
select city, count(*) as total_customers
from (
    select city from OldCustomers
    union all
    select city from NewCustomers
) all_customers
group by city;

-- Tìm thành phố có nhiều khách hàng nhất (dùng Subquery và MAX)
select city, total_customers
from (
    select city, count(*) as total_customers
    from (
        select city from OldCustomers
        union all
        select city from NewCustomers
    ) all_customers
    group by city
) city_counts
where total_customers = (
    select max(total_customers)
    from (
        select city, count(*) as total_customers
        from (
            select city from OldCustomers
            union all
            select city from NewCustomers
        ) all_customers
        group by city
    ) max_sub
);






















