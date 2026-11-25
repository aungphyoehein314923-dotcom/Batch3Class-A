create table products (
id serial primary key ,
name varchar(100) not null,
price integer,
stock_quantity integer default 0
);

/*insert*/
insert into products (name,price,stock_quantity)values('Wireless Mouse',35000,50);
/* insert*/
insert into products (name,price,stock_quantity) values ('Mechanical Keyboard',120000,20),
('HDMI Cable',8000,100);


select name,price
from products;

/* update price*/
update products 
set price=38000
where id=1;

/*update stock_quantity*/
update products 
set stock_quantity=35
where id=2;
/* Delete*/
delete from products 
where id = 3;

alter table products 
add constraint check_price
check (price>=0);

/* reject*/
insert into products (name,price,stock_quantity)
values ('Test Product',-5000,10);