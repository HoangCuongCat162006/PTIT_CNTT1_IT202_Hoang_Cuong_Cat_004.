create database if not exists Hackathon;
use Hackathon;

drop table if exists `User`;
drop table if exists `Product`;
drop table if exists `Order`;
drop table if exists `Order_Detail`;

-- 1
create table `User` (
  user_id varchar(5) not null,
  user_name varchar(100) not null,
  user_email varchar(100) not null unique,
  user_phone varchar(15) not null unique,
  primary key (user_id)
);

create table `Product` (
  product_id varchar(5) not null,
  product_name varchar(150) not null,
  product_price decimal(10,2) not null,
  stock_quantity int not null,
  primary key (product_id)
);

create table `Order` (
  order_id int not null auto_increment,
  user_id varchar(5) not null,
  order_date date not null,
  total_price decimal(10,2) not null,
  order_status varchar(20)not null,
  primary key (order_id),
  foreign key (user_id) references `User`(user_id)
);

create table `Order_Detail` (
  order_detail_id int not null auto_increment,
  order_id int not null,
  product_id varchar(5) not null,
  quantity int not null,
  unit_price decimal(10,2) not null,
  primary key  (order_detail_id),
  foreign key (order_id)   references `Order`(order_id),
  foreign key (product_id) references `Product`(product_id)
);

-- 2
insert into `User` (user_id, user_name, user_email, user_phone) 
values
('U001','Nguyễn Văn An','an.nguyen@gmail.com','0912345678'),
('U002','Trần Thị Bích','bich.tran@gmail.com','0923456789'),
('U003','Lê Hoàng Minh','minh.le@gmail.com','0934567890'),
('U004','Phạm Thu Hà','ha.pham@gmail.com','0945678901'),
('U005','Võ Quốc Huy','huy.vo@gmail.com','0956789012');

insert into `Product` (product_id,product_name,product_price,stock_quantity)
values
('P001','Áo thun nam','199000','50'),
('P002','Quần jean nữ','399000','40'),
('P003','Giày sneaker','899000','30'),
('P004','Túi xách thời trang','599000','20'),
('P005','Đồng hồ đeo tay','1299000','15');

insert into `Order` (order_id,user_id,order_date,total_price,order_status)
values
('1','U001','2025-03-01','1098000','Completed'),
('2','U002','2025-03-02','399000','Completed'),
('3','U003','2025-03-03','1798000','Processing'),
('4','U004','2025-03-04','599000','Cancelled'),
('5','U005','2025-03-05','1299000','Pending');

insert into `Order_Detail` (order_detail_id,order_id,product_id,quantity,unit_price)
values
('1','1','P001','2','199000'),
('2','2','P002','1','899000'),
('3','3','P003','1','399000'),
('4','4','P004','1','1299000'),
('5','5','P005','1','599000');

-- 3 
update `User`
set user_phone = '096532628'
where user_id = 'U003';

-- 4
update `Order`
set order_status = 'Cancelled'
where order_id = 3;

-- 5
delete from `Order`
where order_status = 'Cancelled'
  and order_date < '2025-03-04';
  
-- Truy van du lieu co ban
-- 6
select order_id, order_date, order_status
from `Order`
where order_status = 'Completed'
  and order_date > '2025-03-01';

-- 7
select user_name, user_phone, user_email
from `User`
where user_phone LIKE '09%';

-- 8
select order_id, user_id, order_date
from `Order`
order by order_date DESC;

-- 9
select *from `Order`
where order_status = 'Completed'
order by order_date asc
limit 3;

-- 10
select user_id , user_name
from `User`
order by user_id asc
limit 3 offset 2;

-- Truy van du lieu nang cao 
-- 11
select `Order`.order_id, `User`.user_name, `Order`.order_date, `Order`.total_prrice
from `Order`
join `User` on `Order`.user_id = `User`.user_id
where `Order`.order_status = 'Completed';

-- 12
select `Product`.product_id , `Product`.product_name , `Order_Detail`.order_id
from `Product`
left join `Order_Detail` on `Product`.product_id = `Order_Detail`.order_id
order by `Product`.product_id;

-- 13
select order_status , count(*) as Total_Order
from `Order`
group by order_status;

-- 14
select user_id , count(*) as Count_Order
from `Order`
group by user_id
having COUNT(*)  >= 2;

-- 15
select order_id, order_date, total_price
from `Order`
where total_price > (
  select avg(total_price) from `Order`
);


