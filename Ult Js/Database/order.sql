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