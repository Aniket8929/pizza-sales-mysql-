# 🍕 Pizza Sales SQL Analysis Project

![SQL](https://img.shields.io/badge/SQL-MySQL_8.0-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-blue?style=flat-square)

A comprehensive SQL portfolio project that analyzes a pizza restaurant's sales data to answer **40 real-world business questions** — from basic revenue metrics to advanced window-function analytics.

---

## 📌 Project Overview

This project uses **MySQL** to explore a Pizza Sales dataset and derive actionable business insights. It's designed to demonstrate practical, end-to-end SQL proficiency across four levels of complexity: basic aggregation, intermediate KPIs, time-based trend analysis, and advanced analytical queries using CTEs and window functions.

## 🛠️ Technologies Used

- MySQL 8.0
- MySQL Workbench
- SQL (Joins, Subqueries, Aggregate Functions)
- Common Table Expressions (CTEs)
- Window Functions (`RANK`, `LAG`, `SUM() OVER`)
- KPI & Business Analysis

## 🗂️ Dataset Schema

The queries reference four related tables:

| Table | Description |
|---|---|
| `orders` | Order-level data — `order_id`, `date`, `time` |
| `order_details` | Line items per order — `order_id`, `pizza_id`, `quantity` |
| `pizzas` | Pizza SKUs — `pizza_id`, `pizza_type_id`, `size`, `price` |
| `pizza_types` | Pizza metadata — `pizza_type_id`, `name`, `category`, `ingredients` |

**Relationships:** `orders` → `order_details` → `pizzas` → `pizza_types`

## 📑 Table of Contents

- [Part 1 — Basic Metrics (Q1–10)](#part-1--basic-metrics-q1-10)
- [Part 2 — Intermediate Analysis (Q11–20)](#part-2--intermediate-analysis-q11-20)
- [Part 3 — Time & Trend Analysis (Q15–20)](#part-3--time--trend-analysis)
- [Part 4 — Advanced Analytics (Q21–40)](#part-4--advanced-analytics-q21-40)
- [Key Business Insights Summary](#-key-business-insights-summary)
- [How to Use](#-how-to-use)
- [License](#-license)

---

## Part 1 — Basic Metrics (Q1–10)

<details>
<summary><b>Q1. What is the total revenue generated?</b></summary>

```sql
SELECT
    ROUND(SUM(p.price * od.quantity), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id;
```

**Insight:** Measures overall business performance; the primary sales KPI.
</details>

<details>
<summary><b>Q2. How many total orders were placed?</b></summary>

```sql
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;
```

**Insight:** Shows customer demand and feeds into Average Order Value calculations.
</details>

<details>
<summary><b>Q3. How many pizzas were sold?</b></summary>

```sql
SELECT
    SUM(quantity) AS total_pizzas_sold
FROM order_details;
```

**Insight:** Helps estimate inventory requirements and measures product demand.
</details>

<details>
<summary><b>Q4. What is the Average Order Value (AOV)?</b></summary>

**Formula:** `AOV = Total Revenue / Total Orders`

```sql
SELECT
    ROUND(
        SUM(od.quantity * p.price) / COUNT(DISTINCT od.order_id),
        2
    ) AS average_order_value
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id;
```

**Insight:** A key business KPI — higher AOV indicates customers spend more per transaction.
</details>

<details>
<summary><b>Q5. What is the average number of pizzas sold per order?</b></summary>

**Formula:** `Avg Pizzas per Order = Total Pizzas Sold / Total Orders`

```sql
SELECT
    ROUND(
        SUM(quantity) / COUNT(DISTINCT order_id),
        2
    ) AS average_pizzas_per_order
FROM order_details;
```

**Insight:** Helps understand buying behavior and inform bundle/combo offers.
</details>

<details>
<summary><b>Q6. Which pizza category generated the highest total revenue?</b></summary>

```sql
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
```

**Insight:** Identifies the most profitable category to prioritize in marketing.
</details>

<details>
<summary><b>Q7. Which pizza size generated the highest revenue?</b></summary>

```sql
SELECT
    p.size,
    ROUND(SUM(p.price * od.quantity), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_revenue DESC;
```

**Insight:** Useful for pricing and inventory decisions by size.
</details>

<details>
<summary><b>Q8. What are the Top 5 highest revenue-generating pizzas?</b></summary>

```sql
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
```

**Insight:** Identifies premium-performing products for promotions and menu optimization.
</details>

<details>
<summary><b>Q9. Which pizza category sold the highest number of pizzas?</b></summary>

```sql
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
```

**Insight:** Reveals the most popular category, aiding inventory and production planning.
</details>

<details>
<summary><b>Q10. Which pizza size sold the highest number of pizzas?</b></summary>

```sql
SELECT
    p.size,
    SUM(od.quantity) AS total_pizzas_sold
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_pizzas_sold DESC
LIMIT 1;
```

**Insight:** Determines customer size preferences to support stock planning.
</details>

---

## Part 2 — Intermediate Analysis (Q11–20)

<details>
<summary><b>Q11. What are the Top 10 best-selling pizzas by quantity sold?</b></summary>

```sql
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
```

**Insight:** Identifies customer favorites; optimizes inventory and menu planning.
</details>

<details>
<summary><b>Q12. Which pizzas generated above-average revenue?</b></summary>

```sql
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
    FROM (
        SELECT SUM(od2.quantity * p2.price) AS revenue
        FROM pizzas p2
        JOIN order_details od2
            ON p2.pizza_id = od2.pizza_id
        GROUP BY p2.pizza_id
    ) AS avg_revenue
)
ORDER BY total_revenue DESC;
```

**Insight:** Highlights high-performing products worth featuring in premium promotions.
</details>

<details>
<summary><b>Q13. What percentage of total revenue does each pizza category contribute?</b></summary>

```sql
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
```

**Insight:** Reveals revenue distribution to guide strategic category investment.
</details>

<details>
<summary><b>Q14. Rank all pizzas based on total revenue generated.</b></summary>

```sql
SELECT
    pt.name,
    SUM(od.quantity * p.price) AS total_revenue,
    RANK() OVER (ORDER BY SUM(od.quantity * p.price) DESC) AS revenue_rank
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name;
```

**Insight:** Quickly identifies top and low performers for sales analysis.
</details>

<details>
<summary><b>Q15. Which hour of the day receives the highest number of orders?</b></summary>

```sql
SELECT
    HOUR(time) AS order_hour,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY HOUR(time)
ORDER BY total_orders DESC
LIMIT 1;
```

**Insight:** Helps schedule staff efficiently and plan deliveries.
</details>

<details>
<summary><b>Q16. Which day of the week receives the highest number of orders?</b></summary>

```sql
SELECT
    DAYNAME(date) AS day_name,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DAYNAME(date), WEEKDAY(date)
ORDER BY total_orders DESC
LIMIT 1;
```

**Insight:** Identifies peak business days for workforce scheduling.
</details>

<details>
<summary><b>Q17. What is the monthly revenue trend?</b></summary>

```sql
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
```

**Insight:** Shows seasonal trends for forecasting and budgeting.
</details>

<details>
<summary><b>Q18. Which month generated the highest revenue?</b></summary>

```sql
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
```

**Insight:** Identifies peak sales periods for seasonal marketing campaigns.
</details>

<details>
<summary><b>Q19. What is the cumulative (running) revenue over time?</b></summary>

```sql
WITH daily_revenue AS (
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
```

**Insight:** Tracks business growth over time — useful for executive dashboards.
</details>

<details>
<summary><b>Q20. Calculate month-over-month revenue growth.</b></summary>

```sql
WITH monthly_revenue AS (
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
        (revenue - LAG(revenue) OVER (ORDER BY month_no)) * 100 /
        LAG(revenue) OVER (ORDER BY month_no),
        2
    ) AS growth_percentage
FROM monthly_revenue;
```

**Insight:** Measures growth trends and evaluates sales performance over time.
</details>

---

## Part 3 — Advanced Analytics (Q21–40)

<details>
<summary><b>Q21. Which pizza categories perform above the overall average revenue?</b></summary>

```sql
WITH category_revenue AS (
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
WHERE revenue > (SELECT AVG(revenue) FROM category_revenue)
ORDER BY revenue DESC;
```

**Insight:** Identifies high-performing categories for management focus.
</details>

<details>
<summary><b>Q22. Find the Top 3 highest revenue-generating pizzas within each category.</b></summary>

```sql
WITH pizza_revenue AS (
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
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS ranking
    FROM pizza_revenue
) t
WHERE ranking <= 3;
```

**Insight:** Surfaces the best sellers within every category for targeted promotions.
</details>

<details>
<summary><b>Q23. Rank pizza sizes based on total revenue.</b></summary>

```sql
SELECT
    p.size,
    SUM(od.quantity * p.price) AS revenue,
    RANK() OVER (ORDER BY SUM(od.quantity * p.price) DESC) AS revenue_rank
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size;
```

**Insight:** Reveals the most profitable size to inform pricing strategy.
</details>

<details>
<summary><b>Q24. Which pizza size has the highest average selling price?</b></summary>

```sql
SELECT
    size,
    ROUND(AVG(price), 2) AS average_price
FROM pizzas
GROUP BY size
ORDER BY average_price DESC;
```

**Insight:** Helps understand pricing across sizes to support pricing decisions.
</details>

<details>
<summary><b>Q25. Which pizza category has the highest average order quantity?</b></summary>

```sql
SELECT
    pt.category,
    ROUND(AVG(od.quantity), 2) AS average_quantity
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY average_quantity DESC;
```

**Insight:** Indicates ordering patterns useful for production planning.
</details>

<details>
<summary><b>Q26. Find pizzas that were never ordered.</b></summary>

```sql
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
```

**Insight:** Identifies underperforming menu items for cleanup or optimization.
</details>

<details>
<summary><b>Q27. Which orders contain more than five pizzas?</b></summary>

```sql
SELECT
    order_id,
    SUM(quantity) AS total_pizzas
FROM order_details
GROUP BY order_id
HAVING SUM(quantity) > 5
ORDER BY total_pizzas DESC;
```

**Insight:** Identifies bulk orders for customer segmentation and discount strategies.
</details>

<details>
<summary><b>Q28. What is the average revenue generated per pizza sold?</b></summary>

```sql
SELECT
    ROUND(
        SUM(od.quantity * p.price) / SUM(od.quantity),
        2
    ) AS average_revenue_per_pizza
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id;
```

**Insight:** Measures the average monetary value of one pizza sold; helps evaluate pricing effectiveness.
</details>

<details>
<summary><b>Q29. Which pizza generated the least revenue?</b></summary>

```sql
SELECT
    pt.name,
    SUM(od.quantity * p.price) AS revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY revenue ASC
LIMIT 1;
```

**Insight:** Highlights low-performing products for menu optimization.
</details>

<details>
<summary><b>Q30. Which pizza category generated the least revenue?</b></summary>

```sql
SELECT
    pt.category,
    SUM(od.quantity * p.price) AS revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue ASC
LIMIT 1;
```

**Insight:** Flags the weakest category for review or repositioning.
</details>

<details>
<summary><b>Q31. Which pizza size generated the least revenue?</b></summary>

```sql
SELECT
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_revenue ASC
LIMIT 1;
```

**Insight:** Identifies underperforming sizes to optimize inventory and pricing.
</details>

<details>
<summary><b>Q32. What is the revenue distribution across pizza sizes?</b></summary>

```sql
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
```

**Insight:** Shows which sizes contribute most, revealing customer purchasing preferences.
</details>

<details>
<summary><b>Q33. Compare revenue from Classic pizzas versus all other categories.</b></summary>

```sql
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
```

**Insight:** Evaluates whether Classic pizzas dominate sales — useful for marketing strategy.
</details>

<details>
<summary><b>Q34. Which pizza category contributes the highest percentage of total orders?</b></summary>

```sql
SELECT
    pt.category,
    COUNT(DISTINCT od.order_id) AS total_orders,
    ROUND(
        COUNT(DISTINCT od.order_id) * 100 /
        (SELECT COUNT(DISTINCT order_id) FROM order_details),
        2
    ) AS order_percentage
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY order_percentage DESC;
```

**Insight:** Identifies the most frequently ordered category to support demand forecasting.
</details>

<details>
<summary><b>Q35. Which pizza sizes are most popular during peak hours?</b></summary>

```sql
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
```

**Insight:** Helps allocate kitchen resources and staffing during peak periods.
</details>

<details>
<summary><b>Q36. Which category has the widest variety of pizzas?</b></summary>

```sql
SELECT
    category,
    COUNT(*) AS total_pizza_types
FROM pizza_types
GROUP BY category
ORDER BY total_pizza_types DESC;
```

**Insight:** Shows product diversity to help evaluate menu balance.
</details>

<details>
<summary><b>Q37. Find the highest-priced pizza in each category.</b></summary>

```sql
WITH ranked_pizzas AS (
    SELECT
        pt.category,
        pt.name,
        p.size,
        p.price,
        RANK() OVER (PARTITION BY pt.category ORDER BY p.price DESC) AS ranking
    FROM pizzas p
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
)
SELECT *
FROM ranked_pizzas
WHERE ranking = 1;
```

**Insight:** Identifies premium menu items for pricing analysis.
</details>

<details>
<summary><b>Q38. Find the lowest-priced pizza in each category.</b></summary>

```sql
WITH ranked_pizzas AS (
    SELECT
        pt.category,
        pt.name,
        p.size,
        p.price,
        RANK() OVER (PARTITION BY pt.category ORDER BY p.price ASC) AS ranking
    FROM pizzas p
    JOIN pizza_types pt
        ON p.pizza_type_id = pt.pizza_type_id
)
SELECT *
FROM ranked_pizzas
WHERE ranking = 1;
```

**Insight:** Identifies budget-friendly options useful for value-menu planning.
</details>

<details>
<summary><b>Q39. Which pizzas have prices higher than the overall average pizza price?</b></summary>

```sql
SELECT
    pt.name,
    p.size,
    p.price
FROM pizzas p
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
WHERE p.price > (SELECT AVG(price) FROM pizzas)
ORDER BY p.price DESC;
```

**Insight:** Identifies premium-priced products for pricing strategy and competitor analysis.
</details>

<details>
<summary><b>Q40. Rank pizza categories by Average Order Value (AOV).</b></summary>

```sql
SELECT
    pt.category,
    ROUND(AVG(od.quantity * p.price), 2) AS average_order_value,
    RANK() OVER (ORDER BY AVG(od.quantity * p.price) DESC) AS category_rank
FROM pizzas p
JOIN order_details od
    ON p.pizza_id = od.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;
```

**Insight:** Highlights categories generating higher revenue per order — supports pricing and upselling strategy.
</details>

---

## 💡 Key Business Insights Summary

- **Revenue KPIs** (total revenue, AOV, pizzas/order) establish the baseline health of the business.
- **Category & size breakdowns** reveal where revenue and volume concentrate, guiding inventory and pricing.
- **Time-based analysis** (hourly, daily, monthly trends, running totals, MoM growth) supports staffing and forecasting decisions.
- **Advanced ranking (CTEs + window functions)** surfaces top/bottom performers at both the overall and per-category level.
- **Outlier detection** (pizzas never ordered, bulk orders, above/below-average pricing) flags menu cleanup and promotion opportunities.

## 🚀 How to Use

1. Set up a MySQL 8.0 instance and load the Pizza Sales dataset (`orders`, `order_details`, `pizzas`, `pizza_types` tables).
2. Clone this repository.
3. Run any query directly in MySQL Workbench or your preferred SQL client.
4. Adjust `LIMIT`, `GROUP BY`, or date filters to explore further.




---

⭐ If you found this project useful, consider giving it a star on GitHub!
