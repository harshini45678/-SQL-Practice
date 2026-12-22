use d30;
create table sales(id int primary key auto_increment,
                   product_name varchar(20),
                   category varchar(20),
                   quantity int,unit_price decimal(10,2),
                   sale_date date,salesperson varchar(20));
insert into sales(product_name, category, quantity, unit_price, sale_date, salesperson)
values
('laptop', 'electronics', 2, 55000, '2026-10-02', 'harshini'),
('mobile', 'electronics', 3, 20000, '2026-10-03', 'rahul'),
('keyboard', 'electronics', 5, 1200, '2026-10-04', 'priya'),
('mouse', 'electronics', 4, 800, '2026-10-05', 'arjun'),
('headphones', 'electronics', 3, 2500, '2026-10-06', 'harshini'),
('rice bag', 'grocery', 10, 1200, '2026-10-07', 'rahul'),
('sugar', 'grocery', 8, 50, '2026-10-08', 'priya'),
('cooking oil', 'grocery', 6, 180, '2026-10-09', 'arjun'),
('wheat flour', 'grocery', 5, 250, '2026-10-10', 'harshini'),
('tea powder', 'grocery', 4, 300, '2026-10-11', 'rahul'),
('t-shirt', 'clothing', 5, 500, '2026-10-12', 'priya'),
('jeans', 'clothing', 3, 1500, '2026-10-13', 'arjun'),
('shirt', 'clothing', 4, 1000, '2026-10-14', 'harshini'),
('jacket', 'clothing', 2, 2500, '2026-10-15', 'rahul'),
('dress', 'clothing', 3, 1800, '2026-10-16', 'priya'),
('mixer', 'home appliances', 2, 3500, '2026-10-17', 'arjun'),
('cooker', 'home appliances', 4, 2200, '2026-10-18', 'harshini'),
('iron box', 'home appliances', 3, 1500, '2026-10-19', 'rahul'),
('fan', 'home appliances', 2, 2800, '2026-10-20', 'priya'),
('kettle', 'home appliances', 5, 1200, '2026-10-21', 'arjun'),
('notebook', 'stationery', 10, 50, '2026-11-01', 'harshini'),
('pen', 'stationery', 20, 10, '2026-11-02', 'rahul'),
('pencil', 'stationery', 15, 5, '2026-11-03', 'priya'),
('school bag', 'stationery', 3, 800, '2026-11-04', 'arjun'),
('drawing book', 'stationery', 8, 100, '2026-11-05', 'harshini'),
('face wash', 'beauty', 5, 250, '2026-11-06', 'rahul'),
('shampoo', 'beauty', 4, 350, '2026-11-07', 'priya'),
('perfume', 'beauty', 2, 1500, '2026-11-08', 'arjun'),
('moisturizer', 'beauty', 3, 450, '2026-11-09', 'harshini'),
('sunscreen', 'beauty', 6, 300, '2026-11-10', 'rahul'),
('laptop', 'electronics', 1, 55000, '2026-11-11', 'priya'),
('mobile', 'electronics', 2, 20000, '2026-11-12', 'arjun'),
('keyboard', 'electronics', 6, 1200, '2026-11-13', 'harshini'),
('mouse', 'electronics', 8, 800, '2026-11-14', 'rahul'),
('headphones', 'electronics', 4, 2500, '2026-11-15', 'priya'),
('rice bag', 'grocery', 12, 1200, '2026-12-01', 'arjun'),
('sugar', 'grocery', 10, 50, '2026-12-02', 'harshini'),
('cooking oil', 'grocery', 8, 180, '2026-12-03', 'rahul'),
('wheat flour', 'grocery', 7, 250, '2026-12-04', 'priya'),
('tea powder', 'grocery', 6, 300, '2026-12-05', 'arjun'),
('t-shirt', 'clothing', 8, 500, '2026-12-06', 'harshini'),
('jeans', 'clothing', 5, 1500, '2026-12-07', 'rahul'),
('shirt', 'clothing', 6, 1000, '2026-12-08', 'priya'),
('jacket', 'clothing', 3, 2500, '2026-12-09', 'arjun'),
('dress', 'clothing', 4, 1800, '2026-12-10', 'harshini'),
('mixer', 'home appliances', 3, 3500, '2026-12-11', 'rahul'),
('cooker', 'home appliances', 5, 2200, '2026-12-12', 'priya'),
('iron box', 'home appliances', 4, 1500, '2026-12-13', 'arjun'),
('fan', 'home appliances', 3, 2800, '2026-12-14', 'harshini'),
('kettle', 'home appliances', 6, 1200, '2026-12-15', 'rahul');

select sum(quantity * unit_price) as total_revenue from sales;
select avg(unit_price) as unit_price from sales;
select min(quantity) as min_quantity,
       max(quantity) as max_quantity from sales;
       
select category,sum(quantity * unit_price) as total_revenue from sales group by category;
select salesperson,avg(quantity) as avg_quantity from sales group by salesperson;

select product_name, sum(quantity) as total_units_sold,
                     sum(quantity * unit_price) as total_revenue from sales
                     group by product_name
					 order by total_revenue desc;

select category,sum(quantity*unit_price) as total_revenue from sales
                    group by category 
                    having sum(quantity*unit_price) > (select avg(quantity * unit_price) from sales);

select count(*) as total_transactions from sales where month(sale_date) = month((select max(sale_date) from sales))and 
												 year(sale_date) = year((select max(sale_date) from sales));

select salesperson,sum(quantity * unit_price) as total_revenue from sales
								              group by salesperson
                                              order by total_revenue desc limit 3;

create view category_sales_summary as select category,sum(quantity * unit_price) as total_revenue,
													  count(*) as transaction_count,
                                                      avg(quantity * unit_price) as average_revenue from sales
                                                      group by category;
select * from category_sales_summary where average_revenue > 5000;

select count(*) from sales;

select * from sales;

select * from category_sales_summary;
