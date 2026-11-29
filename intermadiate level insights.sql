# Inermadiate_Level_Practice_Questions:

#QUESTION NO_1:
# Join the necessary tables to find the total quantity of each pizza category ordered:
select pt.category , sum(od.quantity) as Quantity
from pizza_types as pt 
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join order_detail as od
on od.pizza_id = p.pizza_id
group by pt.category
order by quantity desc; 



#QUESTION NO_2:
# Determine the distribution of orders by hour of the day:

select pt.pizza_name , hour(o.order_time) as Hours ,  count(od.order_id) as order_count
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join order_detail as od
on od.pizza_id = p.pizza_id
join orders as o
on o.order_id = od.order_id
group by pt.pizza_name , hour(o.order_time)
order by order_count desc;

#QUESTION NO_3:
# Join relevant tables to find the category-wise distribution of pizzas:

select pt.category , count(pt.pizza_type_id) as Pizza_types
from pizza_types as pt
group by pt.category 
order by pizza_types desc;

select pizza_id from pizzas;
select pizza_type_id from pizza_types;



#QUESTION NO_4:
# Group the orders by date and calculate the average number of pizzas ordered per day:

SELECT 
    ROUND(AVG(Quantity), 0) AS avg_orders
FROM
    (SELECT 
        o.order_date, SUM(od.quantity) AS Quantity
    FROM
        orders AS o
    JOIN order_detail AS od ON o.order_id = od.order_id
    GROUP BY o.order_date) AS Total_Quantity;


#QUESTION NO_5:
# Determine the top 3 most ordered pizza types based on revenue:
select pt.pizza_name , sum(p.price * od.quantity) as Revenue
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join order_detail as od
on od.pizza_id = p.pizza_id
group by pt.pizza_name
order by Revenue desc
limit 3;


