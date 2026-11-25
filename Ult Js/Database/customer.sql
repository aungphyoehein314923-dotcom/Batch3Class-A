create table customers(
id serial primary key,
name varchar(100) not null,
email varchar(150) not null unique,
created_at timestamp  default now()
)


insert into customers (name,email) values('Jhon','jhondoe@gmail.com')

insert into customers (name,email)
values ('Alice Smith','alice@gmail.com'),
('Bob Johnson','bob@gmail.com')

select * from customers
select name,email from customers

/*update*/
update customers 
set email='alice.smith@outlook.com'
where id=2;
/*delete*/
delete from customers 
where id=3;