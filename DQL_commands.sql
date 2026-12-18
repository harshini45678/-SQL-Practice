use d30;
-- 1. Create Products table

create table products(product_id int not null,
                      name varchar(20) not null,
                      price int not null,
                      category_id int
					  );

-- 2. Create Categories table

create table categories(category_id int,
                        category_name varchar(30) unique
						);

-- 3. Insert data into Categories

insert into categories values(1, 'Electronics'),
                             (2, 'Clothing'),
                             (3, 'Home Appliances'),
                             (4, 'Accessories');

-- 4. Insert data into Products

insert into products values(101, 'Laptop', 100000, 1),
                           (102, 'Shirt', 1500, 2),
                           (103, 'Refrigerator', 40000, 3),
						   (104, 'Mouse', 500, 4),
						   (105, 'Keyboard', 1200, 4);

-- 5. Display only name and price (Projection)

select name, price from products;

-- 6. Display products with price greater than 10000 (Selection)

select * from products where price > 10000;

-- 7. Join Products and Categories
-- Display products belonging to Electronics

select p.name, c.category_name from products p inner join categories c on p.category_id = c.category_id
where c.category_name = 'Electronics';
select * from products;
select * from categories;