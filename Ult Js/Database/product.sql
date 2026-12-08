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

select * from products where  name ='Wireless Mouse';


select * from products where price> 20000;

select * from products where price>=37000 and stock_quantity <25;

select * from products where not name ='HDMI Cable';
select * from products where price between  10000 and 40000;
select * from  products where name like '%Mechanical%';
--odering
select * from products order by price asc;
select * from products order by price desc ;
select * from products order by name asc;

--combing where clause and filtering
select * from products where stock_quantity >0 order by price desc ;

--limit row
select * from products order by price desc limit 2 ;
 --Aggregrate fonction counnt(),sum(),min(),max(),avg()
 select count(*) from products;
 select sum(stock_quantity ) from products;
 select MIN(price) as cheapest_price,MAX(price ) as priciest_price from products;
 select name, AVG(price) from products group by name ;



