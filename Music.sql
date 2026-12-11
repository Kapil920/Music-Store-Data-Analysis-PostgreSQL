CREATE TABLE album (
    album_id INT PRIMARY KEY,
    title VARCHAR(100),
    artist_id INT
);

create table artist(
	artist_id int primary key,
	name varchar(200)
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    company VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(20),
    phone VARCHAR(30),
    fax VARCHAR(30),
    email VARCHAR(100) NOT NULL,
    support_rep_id INT
);
drop table customer;
select * from album;
select * from customer;

create table Employee (
	employee_id int primary key,
	first_name varchar(100) not null,
	last_name varchar(100) not null,
	title varchar(100),
	reports_to int,
	levels varchar(50),
	birth_date date,
	hire_date date, 
	address varchar (150),
	city varchar(50),
	state varchar(50),
	country varchar(50),
	postal_code varchar(50),
	phone_no varchar(50),
	fax varchar(50),
	email_id varchar(100) not null
);


select * from employee;

Drop table employee;



CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    date_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employee (employee_id, name)
VALUES (1, 'Kapil');

create table genre(
	genre_id int primary key not null,
	name varchar(50) not null);

select * from genre;


create table invoice(
	invoice_id int primary key,
	customer_id int not null,
	invoice_date date,
	billing_address varchar(100),
	billing_city varchar(50),
	billing_state varchar(50),
	billing_country varchar(50),
	billing_postal_code varchar(20),
	total float,
	FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

select * from invoice;


create table invoice_line(
	invoice_line_id int primary key,
	invoice_id int not null,
	track_id int,
	unit_price float,
	quantity int
);

select * from invoice_line;


create table media_type(
	media_type_id int primary key,
	name varchar(50)
);

select * from media_type; 



create table playlist(
	playlist_id int primary key,
	name varchar(50)
);

select * from playlist;

create table playlist_track(
	playlist_ID int,
	track_id int  
);

select * from playlist_track;


create table track(
	track_id int primary key,
	name varchar(50),
	album_id int ,
	media_type_id int,
	genre_id int,
	composer varchar(200),
	milliseconds int,
	bytes int,
	unit_price float
);
ALTER TABLE track
ALTER COLUMN name TYPE VARCHAR(300);


drop table track;
select * from track;



Select distinct(*) from album;
Select * from artist;
Select * from customer;
Select * from employee;
Select * from genre;
Select * from invoice;
Select * from invoice_line;
Select * from media_type;
Select * from playlistl;
Select * from playlist_track;
Select * from track;



