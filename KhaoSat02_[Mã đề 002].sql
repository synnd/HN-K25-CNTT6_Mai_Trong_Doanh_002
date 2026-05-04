create database movie_manager;
use  movie_manager;

-- Bang movie
create table movies (
	movie_id varchar(5) primary key ,
    title varchar(150) not null unique,
    genre varchar(50) not null,
    duration int not null,
    ticket_price decimal(10,2) not null,
    status varchar(20) not null 
);

-- Bang customers 
create table customers (
	customer_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    customer_type varchar(50) not null 
);

-- Bang bookings 
create table bookings (
	booking_id int primary key auto_increment,
    movie_id varchar(5) not null,
    customer_id varchar(5) not null,
    booking_date date not null,
    seat_number varchar(10),
    foreign key (movie_id) references movies(movie_id),
    foreign key (customer_id)references customers(customer_id)
);

-- Bang payment
create table  payments(
	payment_id int primary key auto_increment,
    booking_id int not null,
    amount decimal(10,2) not null,
    payment_method varchar(50) not null,
    foreign key (booking_id) references bookings(booking_id)
);
-- Thêm ràng buộc cho cột duration: thời lượng phải lớn hơn 0
alter table movies 
add constraint duration check(duration>0);

alter table movies
add constraint status check(status in ('Showing', 'Coming Soon', 'Ended'));

-- Thiết lập giá trị mặc định cho cột status là 'Coming Soon'.
alter table movies 
modify status varchar(20) default 'Coming Soon';

-- Thêm cột release_year (INT) vào bảng Movies.
alter table movies
add release_year int not null;

insert into movies(movie_id, title, genre, duration, ticket_price, status, release_year) values 
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024);


insert into  customers(customer_id, full_name, email, phone,customer_type) values 
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');

insert into bookings(booking_id,movie_id,customer_id,booking_date, seat_number) values 
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08');

insert into payments(payment_id,booking_id,amount,payment_method) values 
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ') ;

-- Cập nhật customer_type của khách hàng 'C02' thành 'VIP'.
update customers set customer_type = 'VIP'
where customer_id = 'C02'; 
set sql_safe_updates =0;
-- Giảm giá vé (ticket_price) đi 5% cho các phim thuộc thể loại 'Tâm lý'.
update movies set ticket_price = ticket_price*0.95
where genre = 'Tâm lý';

-- Xóa các thanh toán (Payments) có số tiền nhỏ hơn 100,000.
delete from payments
where amount <100000;

-- Cập nhật status của các phim sản xuất trước năm 2024 thành 'Ended'.
update movies set status = 'Ended'
where release_year < 2024;

-- Cập nhật seat_number thành 'S00' cho khách 'C01' mượn trong tháng 11/2025 mà chưa có số ghế. 
update bookings set seat_number= 'S00'
where customer_id = 'C01' and year(booking_date) = 2025 and month(booking_date) = 11;

-- Phan 3

-- 1.Liệt kê phim có giá vé từ 80,000 đến 120,000.
select m.title, m.genre, m.duration, m.ticket_price, m.status
from movies m 
where m.ticket_price between  80000 and 120000;

-- 2. Lấy full_name, email của khách hàng họ 'Nguyễn'.
select c.full_name, c.email
from customers c
where c.full_name like('Nguyễn%');

-- 3. Hiển thị title, genre, sắp xếp theo duration giảm dần.
select m.title, m.genre ,m.duration
from movies m
order by duration desc;

-- 4 Lấy ra 3 bộ phim mới nhất (theo release_year).
select m.title, m.genre, m.duration, m.status, m.release_year
from movies m
order by release_year desc
limit 3;

-- 5 Hiển thị đơn đặt vé diễn ra trong tháng 11/2025.
select b.booking_id, b.booking_date, b.seat_number
from bookings b
where year(b.booking_date) = 2025 and month(b.booking_date) = 11;

-- 6.Tìm phim có tên bắt đầu bằng 'L' hoặc kết thúc bằng 'i'.
select m.title, m.genre, m.duration, m.status
from movies m
where title like('L%' ) or title like('%i' );

-- 7 Lấy đơn đặt vé từ ngày '2025-11-01' đến '2025-12-15'.
 select b.booking_id, b.booking_date, b.seat_number
from bookings b
where b.booking_date> '2025-11-01' and  b.booking_date < '2025-12-15';

-- 8 Sắp xếp danh sách khách hàng theo tên (A-Z). 
select c.full_name, c.email, c.phone
from customers c
order by c.full_name desc;

-- 9. Hiển thị thông tin đặt vé của khách hàng loại 'VIP'.
select c.full_name, b.booking_date, b.seat_number
from bookings b
join customers c on c.customer_id = b.customer_id
where customer_type= 'VIP';

-- 10 Thống kê mỗi thể loại có bao nhiêu bộ phim.
select m.genre, count(m.genre)
from movies m
group by m.genre;

-- 11 Liệt kê khách hàng và tổng số lần đặt vé (hiển thị cả người chưa đặt).
select c.full_name,count(b.customer_id) ' Số lần đặt vé'
from bookings b
 left join customers c on c.customer_id = b.customer_id
group by c.full_name, b.customer_id;

-- 12 Tìm các bộ phim chưa từng được đặt vé.
select m.title, m.genre, m.duration, m.status
from movies m
where m.movie_id not in (select movie_id from bookings b);

-- 13 Tính tổng số tiền mỗi khách đã thanh toán.
select c.full_name, c.email, c.phone, sum(p.amount) 'Số tiền đã thanh toán'
from customers c
join bookings b on b.customer_id = c.customer_id
join payments p on b.booking_id = p.booking_id
group by c.customer_id, c.full_name;

-- 14 Hiển thị tên khách đã đặt trên 2 bộ phim khác nhau.
select c.full_name , count(b.customer_id)
from customers c
join bookings b on b.customer_id = c.customer_id
join movies m on m.movie_id = b.movie_id
group by c.full_name
having count(b.customer_id) >=2;

-- 15 Tìm khách đã đặt phim có giá vé cao nhất.
select c.full_name, m.ticket_price
from customers c
join bookings b on b.customer_id = c.customer_id
join movies m on m.movie_id = b.movie_id
where m.ticket_price >= (select max(ticket_price) from movies);

-- 16.Liệt kê phim 'Hành động' đã được đặt vé ít nhất 1 lần.  
select m.title, m.genre, m.ticket_price  , count(b.movie_id) 'Số lần đặt vé'
from movies m
join bookings b on b.movie_id = m.movie_id
where genre ='Hành động'
group by b.movie_id
having count(b.movie_id) >=1;

 