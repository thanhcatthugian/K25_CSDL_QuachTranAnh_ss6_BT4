/*
Hướng tiếp cận 1 (Lọc Trễ - Bad Practice): Không sử dụng mệnh đề WHERE. 
Gom nhóm (GROUP BY) toàn bộ dữ liệu của khách sạn (kể cả đơn Hủy, đơn Lỗi), 
sau đó dùng mệnh đề HAVING để kết hợp hàm tính toán và kiểm tra trạng thái thành công.
Hướng tiếp cận 2 (Lọc Sớm - Clean Code): Sử dụng mệnh đề WHERE để loại bỏ các đơn Hủy/Lỗi ngay từ đầu, 
sau đó mới GROUP BY và dùng HAVING để kiểm tra điều kiện số lượng (>= 50) và doanh thu trung bình (> 3.000.000).
-> Nên sử dụng clean code vì nó sẽ tối ưu hiệu năng xử lý và khi đọc code cũng sẽ dễ dàng hơn
*/

create database ss6bai4;
use ss6bai4;
create table hotels(
id int primary key auto_increment,
name varchar(50) not null,
rent_count int not null
);
create table orders(
id int primary key auto_increment,
hotel_id int,
foreign key(hotel_id) references hotels(id),
stats varchar(50),
total_price decimal(10,2)
);
INSERT INTO hotels (name, rent_count) VALUES
('Khách sạn A', 60), 
('Khách sạn B', 30), 
('Khách sạn C', 80);
INSERT INTO orders (hotel_id, stats, total_price) VALUES
(1, 'completed', 4000000),  
(1, 'completed', 2000000),  
(1, 'cancelled', 5000000),  
(2, 'completed', 5000000),
(3, 'completed', 3500000), 
(3, 'completed', 1000000),  
(3, 'completed', 6000000),  
(1, 'completed', 3100000),
(2, 'completed', 4000000), 
(3, 'completed', 3000000); 
	select o.id as order_id, h.name, avg(o.total_price) as income_of_each_room
    from hotels as h inner join orders as o
    on h.id = o.hotel_id
    where o.stats = 'completed'
    group by o.id,h.name
    having sum(h.rent_count) >=50 and avg(o.total_price)>3000000;
    