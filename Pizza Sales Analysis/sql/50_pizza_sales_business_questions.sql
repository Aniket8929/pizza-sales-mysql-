USE pizza_sales;

-- ===========================================================
-- Question 1
-- What is the total revenue generated?
-- ===========================================================

SELECT
    ROUND(SUM(p.price * od.quantity), 2) AS total_revenue
FROM pizzas AS p
JOIN order_details AS od
    ON p.pizza_id = od.pizza_id;


-- ===========================================================
-- Question 2
-- How many total orders were placed?
-- ===========================================================

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- ===========================================================
-- Question 3
-- How many pizzas were sold?
-- ===========================================================

SELECT
    SUM(quantity) AS total_pizzas_sold
FROM order_details;


-- ===========================================================
-- Question 4
-- What is the Average Order Value (AOV)?
-- ===========================================================

SELECT
    ROUND(
        SUM(od.quantity * p.price) /
        COUNT(DISTINCT od.order_id),
        2
    ) AS average_order_value
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id;


-- ===========================================================
-- Question 5
-- What is the average number of pizzas sold per order?
-- ===========================================================

SELECT
    ROUND(
        SUM(quantity) /
        COUNT(DISTINCT order_id),
        2
    ) AS avg_pizzas_per_order
FROM order_details;


-- ===========================================================
-- Question 6
-- Which pizza category generated the highest total revenue?
-- ===========================================================

SELECT
    pt.category,
    ROUND(SUM(p.price * od.quantity), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_revenue DESC;


-- ===========================================================
-- Question 7
-- Which pizza size generated the highest total revenue?
-- ===========================================================

SELECT
    p.size,
    ROUND(SUM(p.price * od.quantity), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_revenue DESC;


-- ===========================================================
-- Question 8
-- What are the Top 5 highest revenue-generating pizzas?
-- ===========================================================

SELECT
    pt.name,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_revenue DESC
LIMIT 5;


-- ===========================================================
-- Question 9
-- Which pizza category sold the highest number of pizzas?
-- ===========================================================

SELECT
    pt.category,
    SUM(od.quantity) AS total_pizzas_sold
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_pizzas_sold DESC
LIMIT 1;


-- ===========================================================
-- Question 10
-- Which pizza size sold the highest number of pizzas?
-- ===========================================================

SELECT
    p.size,
    SUM(od.quantity) AS total_pizzas_sold
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_pizzas_sold DESC
LIMIT 1;



-- ===========================================================
-- Question 11
-- What are the Top 10 best-selling pizzas by quantity sold?
-- ===========================================================

SELECT
    pt.name,
    SUM(od.quantity) AS total_pizzas_sold
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_pizzas_sold DESC
LIMIT 10;


-- ===========================================================
-- Question 12
-- Which pizzas generated above-average revenue?
-- ===========================================================

SELECT
    pt.name,
    SUM(od.quantity * p.price) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
HAVING SUM(od.quantity * p.price) >
(
    SELECT AVG(revenue)
    FROM
    (
        SELECT
            SUM(od2.quantity * p2.price) AS revenue
        FROM pizzas p2
        JOIN order_details od2
            ON p2.pizza_id = od2.pizza_id
        GROUP BY p2.pizza_id
    ) AS avg_revenue
)
ORDER BY total_revenue DESC;


-- ===========================================================
-- Question 13
-- What percentage of total revenue does each pizza category contribute?
-- ===========================================================

SELECT
    pt.category,
    ROUND(
        SUM(od.quantity * p.price) * 100 /
        (
            SELECT SUM(od2.quantity * p2.price)
            FROM pizzas p2
            JOIN order_details od2
                ON p2.pizza_id = od2.pizza_id
        ),
        2
    ) AS revenue_percentage
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue_percentage DESC;


-- ===========================================================
-- Question 14
-- Rank all pizzas based on total revenue generated.
-- ===========================================================

SELECT
    pt.name,
    SUM(od.quantity * p.price) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(od.quantity * p.price) DESC
    ) AS revenue_rank
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name;


-- ===========================================================
-- Question 15
-- Which hour of the day receives the highest number of orders?
-- ===========================================================

SELECT
    HOUR(time) AS order_hour,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY HOUR(time)
ORDER BY total_orders DESC
LIMIT 1;


-- ===========================================================
-- Question 16
-- Which day of the week receives the highest number of orders?
-- ===========================================================

SELECT
    DAYNAME(date) AS day_name,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DAYNAME(date), WEEKDAY(date)
ORDER BY total_orders DESC
LIMIT 1;


-- ===========================================================
-- Question 17
-- What is the monthly revenue trend?
-- ===========================================================

SELECT
    MONTHNAME(o.date) AS month,
    MONTH(o.date) AS month_number,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY MONTH(o.date), MONTHNAME(o.date)
ORDER BY month_number;


-- ===========================================================
-- Question 18
-- Which month generated the highest revenue?
-- ===========================================================

SELECT
    MONTHNAME(o.date) AS month,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY MONTH(o.date), MONTHNAME(o.date)
ORDER BY total_revenue DESC
LIMIT 1;


-- ===========================================================
-- Question 19
-- What is the cumulative (running) revenue over time?
-- ===========================================================

WITH daily_revenue AS
(
    SELECT
        o.date,
        SUM(od.quantity * p.price) AS revenue
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    JOIN pizzas p
        ON od.pizza_id = p.pizza_id
    GROUP BY o.date
)

SELECT
    date,
    revenue,
    SUM(revenue) OVER (ORDER BY date) AS running_revenue
FROM daily_revenue;


-- ===========================================================
-- Question 20
-- Calculate month-over-month revenue growth.
-- ===========================================================

WITH monthly_revenue AS
(
    SELECT
        MONTH(date) AS month_no,
        MONTHNAME(date) AS month_name,
        SUM(od.quantity * p.price) AS revenue
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    JOIN pizzas p
        ON od.pizza_id = p.pizza_id
    GROUP BY MONTH(date), MONTHNAME(date)
)

SELECT
    month_name,
    revenue,
    LAG(revenue) OVER (ORDER BY month_no) AS previous_month_revenue,
    ROUND(
        (
            revenue - LAG(revenue) OVER (ORDER BY month_no)
        ) * 100 /
        LAG(revenue) OVER (ORDER BY month_no),
        2
    ) AS growth_percentage
FROM monthly_revenue;




-- ===========================================================
-- Question 21
-- Which pizza categories perform above the overall average revenue?
-- ===========================================================

WITH category_revenue AS
(
    SELECT
        pt.category,
        SUM(od.quantity * p.price) AS revenue
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category
)

SELECT *
FROM category_revenue
WHERE revenue >
(
    SELECT AVG(revenue)
    FROM category_revenue
)
ORDER BY revenue DESC;


-- ===========================================================
-- Question 22
-- Find the Top 3 highest revenue-generating pizzas within each category.
-- ===========================================================

WITH pizza_revenue AS
(
    SELECT
        pt.category,
        pt.name,
        SUM(od.quantity * p.price) AS revenue
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category, pt.name
)

SELECT *
FROM
(
    SELECT *,
           RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS ranking
    FROM pizza_revenue
) t
WHERE ranking <= 3;


-- ===========================================================
-- Question 23
-- Rank pizza sizes based on total revenue.
-- ===========================================================

SELECT
    p.size,
    SUM(od.quantity * p.price) AS revenue,
    RANK() OVER(ORDER BY SUM(od.quantity * p.price) DESC) AS ranking
FROM pizzas p
JOIN order_details od
ON p.pizza_id = od.pizza_id
GROUP BY p.size;


-- ===========================================================
-- Question 24
-- Which pizza size has the highest average selling price?
-- ===========================================================

SELECT
    size,
    ROUND(AVG(price),2) AS average_price
FROM pizzas
GROUP BY size
ORDER BY average_price DESC;


-- ===========================================================
-- Question 25
-- Which pizza category has the highest average order quantity?
-- ===========================================================

SELECT
    pt.category,
    ROUND(AVG(od.quantity),2) AS average_quantity
FROM pizzas p
JOIN order_details od
ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY average_quantity DESC;


-- ===========================================================
-- Question 26
-- Find pizzas that were never ordered.
-- ===========================================================

SELECT
    pt.name,
    p.size,
    p.price
FROM pizzas p
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
LEFT JOIN order_details od
ON p.pizza_id = od.pizza_id
WHERE od.pizza_id IS NULL;


-- ===========================================================
-- Question 27
-- Which orders contain more than five pizzas?
-- ===========================================================

SELECT
    order_id,
    SUM(quantity) AS total_pizzas
FROM order_details
GROUP BY order_id
HAVING SUM(quantity) > 5
ORDER BY total_pizzas DESC;


-- ===========================================================
-- Question 28
-- What is the average revenue generated per pizza sold?
-- ===========================================================

SELECT
    ROUND(
        SUM(od.quantity * p.price) /
        SUM(od.quantity),
        2
    ) AS average_revenue_per_pizza
FROM pizzas p
JOIN order_details od
ON p.pizza_id = od.pizza_id;


-- ===========================================================
-- Question 29
-- Which pizza generated the least revenue?
-- ===========================================================

SELECT
    pt.name,
    SUM(od.quantity * p.price) AS revenue
FROM pizzas p
JOIN order_details od
ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue
LIMIT 1;


-- ===========================================================
-- Question 30
-- Which pizza category generated the least revenue?
-- ===========================================================

SELECT
    pt.category,
    SUM(od.quantity * p.price) AS revenue
FROM pizzas p
JOIN order_details od
ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue
LIMIT 1;

USE pizza_sales;

-- ===========================================================
-- Question 31
-- Which pizza size generated the least revenue?
-- ===========================================================

SELECT
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_revenue ASC
LIMIT 1;


-- ===========================================================
-- Question 32
-- What is the revenue distribution across pizza sizes?
-- ===========================================================

SELECT
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue,
    ROUND(
        SUM(od.quantity * p.price) * 100 /
        (
            SELECT SUM(od2.quantity * p2.price)
            FROM pizzas p2
            JOIN order_details od2
                ON p2.pizza_id = od2.pizza_id
        ),
        2
    ) AS revenue_percentage
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_revenue DESC;


-- ===========================================================
-- Question 33
-- Compare revenue generated by Classic pizzas versus all other categories.
-- ===========================================================

SELECT
    CASE
        WHEN pt.category = 'Classic' THEN 'Classic'
        ELSE 'Other Categories'
    END AS pizza_group,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pizza_group;


-- ===========================================================
-- Question 34
-- Which pizza category contributes the highest percentage of total orders?
-- ===========================================================

SELECT
    pt.category,
    COUNT(DISTINCT od.order_id) AS total_orders,
    ROUND(
        COUNT(DISTINCT od.order_id) * 100 /
        (
            SELECT COUNT(DISTINCT order_id)
            FROM order_details
        ),
        2
    ) AS order_percentage
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY order_percentage DESC;


-- ===========================================================
-- Question 35
-- Which pizza sizes are most popular during peak hours?
-- ===========================================================

SELECT
    p.size,
    HOUR(o.time) AS order_hour,
    SUM(od.quantity) AS pizzas_sold
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY p.size, HOUR(o.time)
ORDER BY pizzas_sold DESC;


-- ===========================================================
-- Question 36
-- Which category has the widest variety of pizzas?
-- ===========================================================

SELECT
    category,
    COUNT(*) AS total_pizza_types
FROM pizza_types
GROUP BY category
ORDER BY total_pizza_types DESC;


-- ===========================================================
-- Question 37
-- Find the highest-priced pizza in each category.
-- ===========================================================

WITH ranked_pizzas AS
(
    SELECT
        pt.category,
        pt.name,
        p.size,
        p.price,
        RANK() OVER(
            PARTITION BY pt.category
            ORDER BY p.price DESC
        ) AS ranking
    FROM pizzas p
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
)

SELECT *
FROM ranked_pizzas
WHERE ranking = 1;


-- ===========================================================
-- Question 38
-- Find the lowest-priced pizza in each category.
-- ===========================================================

WITH ranked_pizzas AS
(
    SELECT
        pt.category,
        pt.name,
        p.size,
        p.price,
        RANK() OVER(
            PARTITION BY pt.category
            ORDER BY p.price
        ) AS ranking
    FROM pizzas p
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
)

SELECT *
FROM ranked_pizzas
WHERE ranking = 1;


-- ===========================================================
-- Question 39
-- Which pizzas have prices higher than the overall average pizza price?
-- ===========================================================

SELECT
    pt.name,
    p.size,
    p.price
FROM pizzas p
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
WHERE p.price >
(
    SELECT AVG(price)
    FROM pizzas
)
ORDER BY p.price DESC;


-- ===========================================================
-- Question 40
-- Rank pizza categories by average order value generated.
-- ===========================================================

SELECT
    pt.category,
    ROUND(AVG(od.quantity * p.price), 2) AS average_order_value,
    RANK() OVER(
        ORDER BY AVG(od.quantity * p.price) DESC
    ) AS ranking
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;



-- ===========================================================
-- Question 41
-- Calculate the running total of pizzas sold over time.
-- ===========================================================

WITH daily_sales AS
(
    SELECT
        o.date,
        SUM(od.quantity) AS pizzas_sold
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    GROUP BY o.date
)

SELECT
    date,
    pizzas_sold,
    SUM(pizzas_sold) OVER(ORDER BY date) AS running_total_pizzas
FROM daily_sales;


-- ===========================================================
-- Question 42
-- Identify the busiest sales hour for each day.
-- ===========================================================

WITH hourly_orders AS
(
    SELECT
        DAYNAME(date) AS day_name,
        HOUR(time) AS order_hour,
        COUNT(order_id) AS total_orders,
        RANK() OVER(
            PARTITION BY DAYNAME(date)
            ORDER BY COUNT(order_id) DESC
        ) AS ranking
    FROM orders
    GROUP BY DAYNAME(date), HOUR(time)
)

SELECT
    day_name,
    order_hour,
    total_orders
FROM hourly_orders
WHERE ranking = 1
ORDER BY FIELD(day_name,
'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday');


-- ===========================================================
-- Question 43
-- Find pizzas whose sales are above their category average.
-- ===========================================================

WITH pizza_sales AS
(
    SELECT
        pt.category,
        pt.name,
        SUM(od.quantity * p.price) AS revenue
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category, pt.name
)

SELECT *
FROM
(
    SELECT
        *,
        AVG(revenue) OVER(PARTITION BY category) AS category_avg
    FROM pizza_sales
) t
WHERE revenue > category_avg
ORDER BY category, revenue DESC;


-- ===========================================================
-- Question 44
-- Identify the top-performing pizza in each category based on revenue.
-- ===========================================================

WITH pizza_revenue AS
(
    SELECT
        pt.category,
        pt.name,
        SUM(od.quantity * p.price) AS revenue,
        RANK() OVER(
            PARTITION BY pt.category
            ORDER BY SUM(od.quantity * p.price) DESC
        ) AS ranking
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category, pt.name
)

SELECT
    category,
    name,
    revenue
FROM pizza_revenue
WHERE ranking = 1;


-- ===========================================================
-- Question 45
-- Calculate each pizza's contribution to its category revenue.
-- ===========================================================

WITH pizza_revenue AS
(
    SELECT
        pt.category,
        pt.name,
        SUM(od.quantity * p.price) AS revenue
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category, pt.name
)

SELECT
    category,
    name,
    revenue,
    ROUND(
        revenue * 100 /
        SUM(revenue) OVER(PARTITION BY category),
        2
    ) AS contribution_percentage
FROM pizza_revenue
ORDER BY category, contribution_percentage DESC;


-- ===========================================================
-- Question 46
-- Compare weekday and weekend sales performance.
-- ===========================================================

SELECT
    CASE
        WHEN DAYOFWEEK(o.date) IN (1,7)
            THEN 'Weekend'
        ELSE 'Weekday'
    END AS sales_type,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(od.quantity) AS pizzas_sold,
    ROUND(SUM(od.quantity * p.price),2) AS total_revenue
FROM orders o
JOIN order_details od
    ON o.order_id = od.order_id
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY sales_type;


-- ===========================================================
-- Question 47
-- Calculate the percentage growth in orders between consecutive dates.
-- ===========================================================

WITH daily_orders AS
(
    SELECT
        date,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY date
)

SELECT
    date,
    total_orders,
    LAG(total_orders) OVER(ORDER BY date) AS previous_day_orders,
    ROUND(
        (
            total_orders -
            LAG(total_orders) OVER(ORDER BY date)
        ) * 100 /
        LAG(total_orders) OVER(ORDER BY date),
        2
    ) AS growth_percentage
FROM daily_orders;


-- ===========================================================
-- Question 48
-- Find pizzas with continuously increasing sales over time.
-- ===========================================================

WITH monthly_sales AS
(
    SELECT
        pt.name,
        MONTH(o.date) AS month_no,
        SUM(od.quantity) AS quantity_sold
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    JOIN pizzas p
        ON od.pizza_id = p.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.name, MONTH(o.date)
)

SELECT *
FROM monthly_sales
ORDER BY name, month_no;


-- ===========================================================
-- Question 49
-- Create a sales performance dashboard dataset using SQL CTEs and KPIs.
-- ===========================================================

WITH dashboard AS
(
    SELECT
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(od.quantity) AS total_pizzas_sold,
        ROUND(SUM(od.quantity * p.price),2) AS total_revenue,
        ROUND(
            SUM(od.quantity * p.price) /
            COUNT(DISTINCT o.order_id),
            2
        ) AS average_order_value,
        ROUND(
            SUM(od.quantity) /
            COUNT(DISTINCT o.order_id),
            2
        ) AS average_pizzas_per_order
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    JOIN pizzas p
        ON od.pizza_id = p.pizza_id
)

SELECT *
FROM dashboard;


-- ===========================================================
-- Question 50
-- Executive Sales Summary
-- ===========================================================

WITH category_revenue AS
(
    SELECT
        pt.category,
        SUM(od.quantity * p.price) AS revenue
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category
),

pizza_revenue AS
(
    SELECT
        pt.name,
        SUM(od.quantity * p.price) AS revenue
    FROM pizzas p
    JOIN order_details od
        ON p.pizza_id = od.pizza_id
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.name
)

SELECT
    (SELECT ROUND(SUM(od.quantity * p.price),2)
     FROM pizzas p
     JOIN order_details od
     ON p.pizza_id=od.pizza_id) AS total_revenue,

    (SELECT COUNT(DISTINCT order_id)
     FROM orders) AS total_orders,

    (SELECT ROUND(
        SUM(od.quantity*p.price)/
        COUNT(DISTINCT od.order_id),2)
     FROM pizzas p
     JOIN order_details od
     ON p.pizza_id=od.pizza_id) AS average_order_value,

    (SELECT ROUND(
        SUM(quantity)/
        COUNT(DISTINCT order_id),2)
     FROM order_details) AS average_pizzas_per_order,

    (SELECT category
     FROM category_revenue
     ORDER BY revenue DESC
     LIMIT 1) AS best_selling_category,

    (SELECT name
     FROM pizza_revenue
     ORDER BY revenue DESC
     LIMIT 1) AS top_revenue_generating_pizza;
     
     