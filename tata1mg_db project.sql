 use tata1mg_db;
 
 # total orders, delivered orders, revenue and AOV of oct 2026
 
-- select count(order_id) as total_orders from orders 
-- where year(order_datetime) = 2026 and month(order_datetime) = "10";

-- select count(order_id) as delivered_orders from orders where order_status = "Delivered"
-- and year(order_datetime) = 2026 and month(order_datetime) = "10";

-- select sum(order_value) as revenue from orders where order_status = "Delivered"
-- and year(order_datetime) = 2026 and month(order_datetime) = "10";

-- select round(sum(order_value)/count(order_id),2) as AOV from orders 
-- where year(order_datetime) = 2026 and month(order_datetime) = "10";

# top 10 cities by total orders, % share of these cities total orders

-- select cities.city_name,
-- count(orders.order_id) as total_orders,
-- concat(round((count(orders.order_id)/(select count(order_id) from orders))* 100, 2), "%") as percent_of_total
-- from cities join customers 
-- on cities.city_id = customers.city_id
-- join orders 
-- on customers.customer_id = orders.customer_id
-- group by cities.city_name 
-- order by total_orders desc limit 10;


# for each express cities find the % of express orders delivered after 60 minutes

--  with cte1 as (select cities.city_name, timestampdiff(minute, orders.order_datetime, orders.delivered_datetime) as minutes_taken
-- from cities join customers 
-- on cities.city_id = customers.city_id
-- join orders 
-- on customers.customer_id = orders.customer_id
-- where orders.delivery_type = "Express")
-- -- (minutes_taken > 60) is a boolean expression 
-- -- i.e will give boolean value true or false 
-- -- and that boolean value will be converted into 1 or 0 
-- -- for sum aggregation function
-- select city_name, 
-- count(minutes_taken) as express_orders,
-- round((sum(minutes_taken > 60)/count(minutes_taken))*100, 2) 
-- as percent_of_late_express_orders
-- from cte1 
-- group by city_name
-- order by percent_of_late_express_orders desc;


# compare fever and cold sales in sep-oct 2026 with sep-oct 2025, yOy growth

-- select * from products;
-- select * from orders;
-- select * from order_items;

with cte1 as (select cities.city_name,
orders.order_datetime,
order_items.quantity* order_items.unit_price as sales
from cities join customers
using(city_id)
join orders
using(customer_id)
join order_items
using(order_id)
join products
using(product_id) # because of filter
where products.category = "Fever & Cold"
and order_items.item_status = "fulfilled"),

cte2025 as (select city_name , sum(sales) as sales_25
from cte1 
where order_datetime >= "2025-09-01" and order_datetime <= "2025-10=31"
group by city_name),

cte2026 as (select city_name , sum(sales) as sales_26
from cte1 
where order_datetime >= "2026-09-01" and order_datetime <= "2026-10=31"
group by city_name)

select cte2025.city_name, cte2025.sales_25, cte2026.sales_26,
 round(((cte2026.sales_26-cte2025.sales_25)/cte2025.sales_25)*100, 2) as YoY_Growth_by_percent
from cte2025 join cte2026 
using(city_name)
order by YoY_Growth_by_percent desc;

