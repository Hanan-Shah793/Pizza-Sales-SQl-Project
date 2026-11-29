## Advance Level Practice Questions:

##QUESTION NO_1:
# Calculate the percentage contribution of each pizza type to total revenue:
select category , Revenue ,round((Revenue) * 100 / sum(Revenue) over() , 2) as Each_Revenue_percentage
 from
(select pt.category , round(sum(p.price * od.quantity) , 0) as Revenue
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join order_detail as od
on od.pizza_id = p.pizza_id
group by pt.category
order by Revenue desc) as Each_pizza_revenue ; 
 
 ## SECOND METHOD:
 
select pt.category , round(sum(p.price * od.quantity) , 0) / (select  sum(p.price * od.Quantity) as Total_Revenue
from pizzas as p
join order_detail as od
on p.pizza_id = od.pizza_id ) * 100 as Revenue 
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join order_detail as od
on od.pizza_id = p.pizza_id
group by pt.category
order by Revenue desc; 

##QUESTION NO_2:
# Analyze the cumulative revenue generated over time: 

with Daily_revenue as (
select o.order_date , round(sum(p.price * od.quantity),0) as Total_Revenue
from pizzas as p
join order_detail as od
on p.pizza_id = od.pizza_id
join orders as o
on o.order_id = od.order_id
group by o.order_date
)
select order_date, Total_Revenue , round(sum(Total_Revenue) over(order by order_date),0)  as Cumulative_Revenue
from Daily_Revenue;

#QUESTION NO_3:
# Determine the top 3 most ordered pizza types based on revenue for each pizza category:
select pizza_name , revenue from
(select category , pizza_name , Revenue , 
rank() over(partition by category order by Revenue)as rn
from
(select pt.category , pt.pizza_name  , sum(p.price * od.quantity) as Revenue
from pizza_types as pt
join pizzas as p
on pt.pizza_type_id = p.pizza_type_id
join order_detail as od
on od.pizza_id = p.pizza_id
group by pt.category , pt.pizza_name 
order by Revenue desc) as A ) as b
where rn <=3;