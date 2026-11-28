---Calculate the total revenue generated from pizza sales

SELECT 
round(sum(order_details.quantity * pizzas.price),2)as total_sales 
FROM 
order_details JOIN pizzas
on order_details.pizza_id = pizzas.pizza_id;


/*Identify the highest-priced pizza.*/
select top 1
pizza_types.name, 
round(pizzas.price,2)AS highest_price
from pizza_types join pizzas
on pizzas.pizza_type_id=pizza_types.pizza_type_id
order by pizzas.price desc ;



---Identify the most common pizza size ordered.
select top 1
pizzas.size, count(order_details.order_details_id) as order_count
from order_details join pizzas
on pizzas.pizza_id = order_details.pizza_id
group by pizzas.size order by order_count desc;


/*List the top 5 most ordered pizza types along with their quantities.*/
select top 5 pizza_types.name,
sum(order_details.quantity) as quantity
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.name order by quantity desc;


/*Join the necessary tables to find the total quantity of each pizza category ordered.*/
select pizza_types.category,
sum(order_details.quantity) as quantity
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.category
order by quantity desc;


/* Determine the distribution of orders by hour of the day */

SELECT
    DATEPART(HOUR, time) AS Order_Hour,
    COUNT(order_id) AS Total_Orders
FROM orders
GROUP BY DATEPART(HOUR, time)
ORDER BY Order_Hour;

/*Join relevant tables to find the category-wise distribution of pizzas.*/

select category, count(name) 
from pizza_types 
group by category;

/*Group the orders by date and calculate the average number of pizzas ordered per day.*/

select avg(quantity) as avrg_pizza_order from
(select orders.date, sum(order_details.quantity) as quantity from orders
join order_details
on order_details.order_id=orders.order_id
group by orders.date) as order_quantity;

/*Determine the top 3 most ordered pizza types based on revenue.*/
select top 3 
pizza_types.name,
sum(pizzas.price*order_details.quantity) as revenue
from pizza_types join pizzas
on pizza_types.pizza_type_id=pizzas.pizza_type_id
join order_details
on order_details.pizza_id=pizzas.pizza_id
group by pizza_types.name order by revenue desc;


/* Calculate percentage contribution of each pizza type to total revenue */
SELECT
    pizza_types.category,
    ROUND(SUM(order_details.quantity * pizzas.price), 2) AS revenue,

    ROUND(
        SUM(order_details.quantity * pizzas.price) * 100.0
        / SUM(SUM(order_details.quantity * pizzas.price)) OVER(),
        2
    ) AS revenue_percentage
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;

/* Analyze the cumulative revenue generated over time */
select date, round(sum(revenue) over(order by date),2) as cum_revenue from  
(select orders.date,
sum(order_details.quantity * pizzas.price) as revenue
from order_details join pizzas
on order_details.pizza_id = pizzas.pizza_id
join orders
on order_details.order_id = orders.order_id
group by orders.date) as sales ;

/*Determine the top 3 most ordered pizza types based on revenue for each pizza category.*/
select category, name, revenue,
rank() over(partition by category order by revenue desc)as rn from
(select pizza_types.category, pizza_types.name,
sum((order_details.quantity)*pizzas.price) as revenue from pizza_types
join pizzas
on pizzas.pizza_type_id=pizzas.pizza_type_id
join order_details
on order_details.pizza_id=pizzas.pizza_id
group by pizza_types.category, pizza_types.name) as n ;