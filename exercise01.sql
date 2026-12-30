create database if not exists BrSe260930_CSDL_Session06 ;
use BrSe260930_CSDL_Session06 ;

create table teachers(
teacher_id int auto_increment primary key ,
full_name varchar(30) not null ,
email varchar(100) not null unique 
);

insert into teachers (full_name , email)
values ('Nguyễn Công Hưởng' , 'nguyenconghuong@gmal.com'),
('Nguyễn Văn B' , 'nguyenvanb@gmal.com') ;



update teachers
set full_name = 'Nguyễn Công Hưởng' ;


create table students (
student_id int auto_increment primary key ,
full_name varchar(30) not null ,
email varchar(100) not null unique 
);

create table courses (
course_id int auto_increment primary key ,
course_name varchar(50) not null unique,
descriptions text not null ,
price decimal(10,2) not null
);


create table enrollments(
course_id int not null ,
student_id int not null ,
primary key (course_id,student_id )
);

alter table courses 
add constraint check (price > 0) ; 

drop table enrollments ;






-- Bài tập 01 session 06

create table categories (
id int auto_increment primary key ,
name varchar(255) not null unique 
);

create table products (
id int auto_increment primary key ,
name varchar(255) not null ,
price double not null check (price >= 0) ,
category_id int not null ,
foreign key(category_id) references categories(id) 

);
-- Thêm 3 sản phẩm mới vào bảng **products**
insert into categories (name)
values ('Thời Trang'), ('Gia Dụng') , ('Điện Tử');

insert into products (name , price , category_id)
values ('Sản phẩm 4' , 15000, 1) ,
('Sản Phẩm 5' , 22000 , 3),
('Sản Phẩm 6' , 13000 , 2)
;

-- - Cập nhật giá của một sản phẩm đã có
update products 
set name = 'Iphone 18'
where id = 3 ;

-- - Xóa một sản phẩm
delete from products 
where id = 3 ;


-- - Hiển thị tất cả sản phẩm, sắp xếp theo giá
select * from products order by price desc limit 3 offset 2


-- - Thống kê số lượng sản phẩm cho từng danh mục
select c.name , count(p.id) as so_luong_san_pham 
from categories c 
join products p on c.id = p.category_id
group by c.name ;

