 drop database if exists minimart_db;
 
 create database minimart_db;
 use minimart_db;
 
 -- phan 1
 create table customers (
	customer_id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) not null unique,
    address varchar(255),
    customer_type enum('normal', 'vip') default 'normal'
 );
 
 create table products (
	product_id int primary key auto_increment,
	product_name varchar(150) not null,
	category varchar(50),
	price decimal(15, 2) check(price > 0),
	stock int default 0 check (stock >= 0)
 );
 
 create table orders (
	order_id int primary key auto_increment,
    customer_id int,
    order_date datetime default current_timestamp,
    status enum('completed', 'cancelled') default 'completed',
    foreign key (customer_id) references customers(customer_id)
 );
 
 create table order_details (
	id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int check (quantity > 0),
    total_price decimal(15, 2), 
	foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
 );
 
 -- phan 2
 insert into customers (full_name, phone, address, customer_type) values
('nguyen van an', '0901112223', 'hanoi', 'vip'),
('tran thi binh', '0904445556', 'hcm', 'vip'),
('le minh cuong', '0907778889', 'danang', 'normal'),
('pham hoang dung', '0912223334', 'hue', 'normal'),
('vu thi em', '0915556667', 'cantho', 'normal'),
('dang van phuoc', '0918889990', 'haiphong', 'normal'),
('hoang thi giau', '0921112223', 'quangninh', 'normal');

insert into products (product_name, category, price, stock) values
('sua tuoi vinamilk', 'beverages', 30000.00, 50),
('coca cola 330ml', 'beverages', 10000.00, 100),
('banh mi tuoi', 'bakery', 15000.00, 20),
('banh trung thu', 'bakery', 150000.00, 0), 
('mi goi hao hao', 'food', 4000.00, 500),
('gao tam thom', 'food', 250000.00, 30),
('nuoc giat omo', 'household', 180000.00, 15),
('nuoc rua chen', 'household', 25000.00, 40),
('khan giay', 'household', 12000.00, 60),
('dau an neptune', 'food', 45000.00, 80);

insert into orders (customer_id, order_date, status) values
(1, '2026-04-20 08:00:00', 'completed'),
(2, '2026-04-21 09:30:00', 'completed'),
(3, '2026-04-22 10:15:00', 'cancelled'), 
(1, '2026-04-23 14:00:00', 'completed'),
(5, '2026-04-24 16:45:00', 'completed');

insert into order_details (order_id, product_id, quantity, total_price) values
(1, 1, 2, 60000.00), (1, 2, 5, 50000.00), (1, 5, 10, 40000.00),
(2, 6, 1, 250000.00), (2, 10, 2, 90000.00),
(3, 3, 4, 60000.00), (3, 7, 1, 180000.00),
(4, 1, 5, 150000.00), (4, 2, 3, 30000.00), (4, 9, 2, 24000.00),
(5, 8, 2, 50000.00), (5, 5, 5, 20000.00);

-- ngay 26/04
-- danh sach nuoc giai khat trong 10 - 50K
select product_name, category, price, stock
from products 
where category = 'beverages' and price between 10000 and 50000 and stock > 0;

-- khach hang ho nguyen hoac o ha noi
select full_name, phone, address
from customers
where full_name like 'nguyen%' or address = 'hanoi';

-- danh sach don hang
select 
    o.order_id, 
    o.order_date, 
    o.status, 
    c.full_name as customer_name
from orders o
join customers c on o.customer_id = c.id
order by o.order_date desc;

-- bien lai
select 
    c.full_name as customer_name, 
    o.order_date, 
    p.product_name, 
    od.quantity, 
    p.price as unit_price
from order_details od
join orders o on od.order_id = o.id
join customers c on o.customer_id = c.id
join products p on od.product_id = p.id;

-- kh chưa mua hang 
select c.full_name, c.phone, c.address 
from customers c
left join orders o on c.id = o.customer_id
where o.id is null;
