create database book_manage;
use book_manage;

create table books(
	bookId char(5) primary key,
    bookName varchar(200) not null,
    bookQuantity int check( bookQuantity >= 0),
    rentPay decimal default 5000
);

alter table books
add ngayNhap date;

create table borrow_books(
	borrowId int auto_increment primary key,
    bookId char(5) not null,
    rentDay date default (current_date),
    foreign key (bookId) references books(bookId)
);