use d30;
create table users(user_id int primary key,
                   email varchar(20) unique);
create table products(product_id int primary key,
					  price int check(price > 0),
                      created_at timestamp default current_timestamp);
create table orders(order_id int primary key,
					ur_id int ,foreign key(ur_id) references users(user_id),
                    order_total bigint not null);
create table orderitems(order_item_id int primary key,
                        order_id int,foreign key(order_id) references orders(order_id),
                        product_id int,foreign key(product_id) references products(product_id),
                        quantity int check(quantity>=1));
insert into users values(100,"abc@gmail.com");
insert into users values(100,"a@gmail.com");
insert into products(product_id,price) values(1020, 2000);
insert into products(product_id, price) values (1021, -500);
insert into orders values(1,100,200);
insert into orders values(2,202,500);
insert into orderitems values(201,1,1020,2);
insert into orderitems values(202,2,1020,0);
