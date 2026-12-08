create table orders(
id serial primary key,
product_id integer not null,
quantity_ordered integer not null,
order_date timestamp default current_timestamp 
);


insert into orders ( product_id,quantity_ordered)
values(1,2),(2,1),(3,5);

select * from orders 
where quantity_ordered >3;

/*reject without product_id*/
insert into orders (quantity_ordered)values(2);

select * from orders  where product_id =1 or product_id =2;

select  * from orders where product_id in (1,2,5,;8);
--limit row
select * from orders order by order_date  desc limit 1 ;

select product_id,SUM(quantity_ordered ) as total_unit_sold from orders group by orders.product_id ;