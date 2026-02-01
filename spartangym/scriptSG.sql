create database spartangym;

use spartangym;

create table customers(
	id int auto_increment not null primary key,
    name varchar(50) not null,
    last_name varchar(50) not null,
    mother_name varchar(50) null,
    phone_number varchar(12) not null,
    email varchar(100) null,
    status boolean default true
);

create table memberships(
	id int auto_increment not null primary key,
    customer_id int not null,
    membership_type int not null,
    start_date date null default(curdate()),
    end_date date null,
    status boolean default true
);

create table attendance(
	id int auto_increment not null primary key,
    customer_id int not null,
	currentdate timestamp default(current_timestamp()),
    user_id int not null
);

create table transactions(
	id int auto_increment not null primary key,
    currentdate date default (current_date()),
    concept varchar(50) not null, 
    amount decimal (5,2) not null,
    user_id int not null
);

create table reportsTransactions(
	id int auto_increment not null primary key,
    currentdate date default (current_date()),
    total_revenue decimal(5,2) not null default 0.0,
    total_expenses decimal(5,2) not null default 0.0,
    total_final decimal(5,2) not null default 0.0,
    user_id int not null
);


create table products(
	id int  auto_increment not null primary key,
    name varchar(100) not null, 
    stock int default 0, 
	sala_price decimal(5, 2) not null default 0.0    
);

create table movimentProducts(
	id int auto_increment not null primary key,
    product_id int not null, 
    concept varchar(50) not null, 
    amount int not null default 1,
	currentdate date default(current_date()),
    description varchar(50) not null
);

create table users(
	id int auto_increment not null primary key, 
    name varchar(50) not null,
    last_name varchar(50) not null,
    username varchar(18) not null,
    password text not null,
    role_id int not null default 1
);

create table roles(
	id int auto_increment primary key not null, 
    description varchar(50) not null
);


/* Foreign key membership to customers*/
alter table memberships add foreign key (customer_id) references customers(id);
/* Foreign key attendance to customers*/
alter table attendance add foreign key (customer_id) references customers(id);
/* Foreign key attendance to users*/
alter table attendance add foreign key (user_id) references users(id);
/* Foreign key transactions to users*/
alter table transactions add foreign key (user_id) references users(id);
/* Foreign Key moviments to products*/
alter table movimentProducts add foreign key(product_id) references products(id);
/* Foreign Key moviments to products*/
alter table users add foreign key(role_id) references roles(id);
/* Foreign Key reports to users*/
alter table reportsTransactions add foreign key(user_id) references users(id);


