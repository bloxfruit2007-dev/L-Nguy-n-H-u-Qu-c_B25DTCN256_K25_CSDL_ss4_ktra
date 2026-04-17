create database shopManager;
use shopManager;

create table Categories 	(
	Categories_Id int auto_increment primary key,
    Categories_Name varchar(50) not null
);

create table Products(
	Product_id int auto_increment primary key,
	Product_name varchar(50) primary key,
    Price int not null,
	Stock int ,
	Category_id int,
    foreign key (Category_id)
    references Categories(Category_id)
);

insert into Categories (Categories_Id, Categories_Name)
values
('01', 'Điện tử'),
('02', 'Thời trang');

insert into Products (Product_id, Product_name,Price,Stock,Category_id)
values
('01', 'iPhone 15', '25000000' ,'10', '01'),
('02', 'Samsung S23', '20000000', '5', '01'),
('03', 'Áo sơ mi nam', '500000', '50', '02'),
('04', 'Giày thể thao', '1200000', '20', '02');

update products
set Price= 26000000
where Product_id ='01';

update products
set stock= stock + 10
where Category_id ='01';

delete from Products
where Product_id='04';

delete from Products
where Price<1000000;

select * from Products;
select * from Products where Stock >15
