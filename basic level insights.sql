use pizza_hut;

# Basic_Practice_Questions:

## QUESTION NO_1:
# Retrieve the total number of orders placed:
select count(order_id) as Total_orders
from orders;


##QUESTION NO_2;
# Calculate the total revenue generated from pizza sales:
select  sum(p.price * od.Quantity) as Total_Revenue
from pizzas as p
join order_detail as od
on p.pizza_id = od.pizza_id; 


##QUESTION NO_3;
# Identify the highest-priced pizza:
select pt.pizza_name , p.price
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
order by p.price desc
limit 1;


#QUESTION NO_4:
# Identify the most common pizza size ordered:
select p.size , count(od.quantity) as orders_count
from pizzas as p
join order_detail as od
on  p.pizza_id = od.pizza_id
group by p.size 
order by orders_count desc
limit 1 ;


#QUESTION NO_5:
# List the top 5 most ordered pizza types along with their quantities:
select pt.pizza_name ,  pt.pizza_type_id , sum(od.quantity) as Quantity
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join order_detail as od
on od.pizza_id = p.pizza_id
group by pt. pizza_name , pt.pizza_type_id
order by Quantity desc
limit 5;

