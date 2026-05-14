-- 12.Analyze the cumulative revenue generated over time.

select order_date,sum(revenue)over (order by order_date)as cum_reveue from

(select orders.order_date,sum(order_details_id.quantity*pizzas.price) as revenue
from order_details_id join pizzas
on order_details_id.pizza_id= pizzas.pizza_id join orders
on orders.order_id=order_details_id.order_id
group by orders.order_date)as sales; 

