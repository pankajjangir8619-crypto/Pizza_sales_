-- 9.Group the orders by date and calculate the average number of pizzas ordered per day.

SELECT 
    ROUND(AVG(quantity), 0) as avg_Pizza_order_pr_day
FROM
    (SELECT 
        orders.order_date,
            SUM(order_details_id.quantity) AS quantity
    FROM
        orders
    JOIN order_details_id ON orders.order_id = order_details_id.order_id
    GROUP BY orders.order_date) AS order_quantity;