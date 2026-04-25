create database shop_db;
use shop_db;

create table customers (
    customer_id int auto_increment primary key,
    full_name varchar(100),
    phone varchar(15),
    address varchar(100),
    customer_type varchar(10)
);

create table products (
    product_id int auto_increment primary key,
    product_name varchar(100),
    category varchar(50),
    price int,
    stock int
);

create table orders (
    order_id int auto_increment primary key,
    customer_id int,
    order_date date,
    status varchar(20),
    foreign key (customer_id) references customers(customer_id)
);

create table order_details (
    order_detail_id int auto_increment primary key,
    order_id int,
    product_id int,
    quantity int,
    total_price int,
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into customers (full_name, phone, address, customer_type) values
('A','0901','HN','VIP'),
('B','0902','HCM','Normal'),
('C','0903','DN','VIP'),
('D','0904','HP','Normal'),
('E','0905','Hue','Normal'),
('F','0906','CT','Normal'),
('G','0907','NA','Normal');

insert into products (product_name, category, price, stock) values
('iPhone','Phone',20000,10),
('Samsung','Phone',18000,5),
('Xiaomi','Phone',10000,0),
('Macbook','Laptop',25000,7),
('Dell','Laptop',23000,4),
('HP','Laptop',15000,6),
('Tai nghe','Accessory',500,20),
('Chuột','Accessory',300,15),
('Bàn phím','Accessory',700,8),
('Sạc','Accessory',400,12);

insert into orders (customer_id, order_date, status) values
(1,'2024-01-01','completed'),
(2,'2024-01-02','completed'),
(3,'2024-01-03','cancelled'),
(4,'2024-01-04','completed'),
(5,'2024-01-05','completed');

insert into order_details (order_id, product_id, quantity, total_price) values
(1,1,1,20000),
(1,7,2,1000),
(2,2,1,18000),
(2,8,1,300),
(3,3,1,10000),
(3,9,1,700),
(4,4,1,25000),
(4,10,1,400),
(4,7,1,500),
(5,5,1,23000),
(5,6,1,15000),
(5,8,2,600);

update products
set stock = stock - 5
where product_id = 1;