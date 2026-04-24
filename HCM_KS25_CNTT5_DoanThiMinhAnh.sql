create database ShopManager;
Use ShopManager;

create table Categories (
category_id int primary key auto_increment,
category_name varchar(100)
);

create table Products (
product_id int primary key auto_increment,
product_name varchar(100),
price decimal(18, 2),
stock int,
category_id INT,
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

insert into Categories (category_name)
values ('Điện tử'),('Thời trang');

insert into Products (product_name, price, stock, category_id)
values 
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

update products 
set price = 26000000
where product_name = 'iPhone 15';

update products 
set stock = stock + 10
Where category_id = 1;

delete from products 
where product_id = 4;

delete from products 
where price < 1000000;

select *
from products
where stock > 15;

select *
from products
where price between 1000000 and 25000000;

select *
from products
where product_name <> 'iPhone 15'
and stock > 0;

select *
from Products
where category_id <> 1 and price > 500000;

select * from products;
