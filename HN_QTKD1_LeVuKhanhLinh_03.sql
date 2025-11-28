create database Sales_DB;
use Sales_DB;

create table Customers(
	customer_id INT primary key auto_increment,
	customer_name VARCHAR(100) not null,
	email VARCHAR(100) not null unique,
	phone VARCHAR(15),
	address VARCHAR(255)
);

create table Products(
	product_id INT primary key auto_increment,
	product_name VARCHAR(100) not null,
	price DECIMAL(10, 2) check (price > 0),
	category VARCHAR(50)
);

create table Orders(
	order_id INT primary key auto_increment,
	customer_id INT,
    foreign key (customer_id) references Customers(customer_id),
	product_id INT,
    foreign key (product_id) references Products(product_id),
	quantity INT check (quantity > 0),
	order_date DATE
);

insert into Customers(customer_name, email, phone, address)
values ('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'TP HCM'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Thanh Hoa'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Nghe An');

insert into Products(product_name, price, category)
values ('Laptop Dell XPS', 25000000, 'Dien Tu'),
('iPhone 15 Pro', 30000000, 'Dien Tu'),
('Ao Thun Nam', 200000, 'Thoi Trang'),
('Giay The Thao', 1500000, 'Thoi Trang'),
('Tu Lanh Samsung', 12000000, 'Dien Lanh'),
('May Giat LG', 9000000, 'Dien Lanh'),
('Ban Phim Co', 1500000, 'Phu Kien'),
('Chuot Khong Day', 500000, 'Phu Kien'),
('Noi Com Dien', 800000, 'Gia Dung'),
('Tai Nghe Bluetooth', 2500000, 'Phu Kien');

insert into Orders(customer_id, product_id, quantity, order_date)
values (1, 1, 1, '2024-01-10'),
(2, 2, 1, '2024-01-11'),
(3, 3, 5, '2024-01-12'),
(4, 4, 2, '2024-01-13'),
(5, 5, 1, '2024-01-14'),
(6, 6, 1, '2024-01-15'),
(7, 7, 3, '2024-01-16'),
(8, 8, 10, '2024-01-17'),
(9, 9, 2, '2024-01-18'),
(10, 10, 4, '2024-01-19');

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) - (15 điểm)
-- Câu 3: Cập nhật dữ liệu (10 điểm)
-- Cập nhật giá (price) của sản phẩm "iPhone 15 Pro" thành 32000000.
update Products 
set price = 32000000
where product_name = 'iPhone 15 Pro';

-- Cập nhật số lượng (quantity) trong đơn hàng của khách hàng có customer_id = 1 thành 2.
update Orders
set quantity = 2
where customer_id = 1;

-- Câu 4: Cập nhật dữ liệu (5 điểm)
-- Xóa các đơn hàng trong bảng Orders có số lượng (quantity) bằng 10.
delete from Orders
where quantity = 10;

-- Xóa sản phẩm có tên "Chuot Khong Day" khỏi bảng Products
delete from Products
where product_name = 'Chuot Khong Day';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản (20 điểm)
-- Lấy ra danh sách khách hàng sống tại địa chỉ (address) là "TP HCM".
select * from Customers
where address = 'TP HCM';

-- Lấy ra danh sách các sản phẩm thuộc danh mục (category) là "Dien Tu".
select * from Products
where category = 'Dien Tu';

-- Lấy ra các sản phẩm có giá (price) lớn hơn 10,000,000.
select * from Products
where price > 10000000;

-- Tìm kiếm các khách hàng có tên chứa chữ "Dung".
select customer_id, customer_name
from Customers
where customer_name like '%Dung%';

-- Lấy ra 5 đơn hàng được đặt gần đây nhất
select * from Orders
order by order_date desc
limit 5;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên sản phẩm (product_name), Số lượng (quantity) và Ngày đặt (order_date).
select c.customer_name, p.product_name, o.quantity, o.order_date
from Orders o
join Customers c on o.customer_id = c.customer_id
join Products p on o.product_id = p.product_id;

-- Lấy ra tên sản phẩm và giá tiền của các đơn hàng mà khách hàng "Nguyen Van An" đã đặt.
select p.product_name, p.price, c.customer_id, o.order_id
from Orders o
join Customers c on o.customer_id = c.customer_id
join Products p on o.product_id= p.product_id
where c.customer_name = 'Nguyen Van An';

-- Hiển thị tên khách hàng và tổng tiền của đơn hàng (Gợi ý: quantity * price và đặt tên cột là TotalAmount).
select c.customer_name, (quantity * p.price) as TotalAmount
from Orders o
group by customer_name
join Customers c on o.customer_id = c.customer_id
join Products p on o.product_id= p.price;

-- Hiển thị danh sách các sản phẩm chưa có ai đặt hàng.
select c.customer_id, p.product_name
from Orders o
join Customers c on o.customer_id = c.customer_id
join Products p  on o.order_id = p.product_name
where o.quantity is null;

-- Câu 7: Truy vấn gom nhóm (15 điểm)
-- Thống kê số lượng khách hàng theo từng tỉnh/thành phố (address).
select
	address,
    count(customer_id) as so_luong_khach_hang
from Customers
group by Address;

-- Thống kê số lượng sản phẩm có trong mỗi danh mục (category).
select 
	category,
	count(product_id) as so_luong_san_pham
from Products
group by Category;

-- Tìm những tỉnh/thành phố (address) có từ 2 khách hàng trở lên.
select 
	address
from Customers
group by Address
having count(customer_id) >= 2;

-- Câu 8: Truy vấn lồng (10 điểm)
-- Tìm thông tin những sản phẩm (product_name, price) có giá bán cao nhất cửa hàng.
select product_name, price
from Products
where price = (select max(price) from Products);

-- Lấy ra danh sách những khách hàng không mua sản phẩm nào.
select * from Customers
where customer_id in (
	select o.customer_id
    from Orders o 
    join Products p on o.product_id = o.product_id
    where quantity is null 
);