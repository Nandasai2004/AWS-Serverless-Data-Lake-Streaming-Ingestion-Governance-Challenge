
    SELECT
        c.city,

        COUNT(o.order_id) AS total_orders,

        COUNT(
            DISTINCT o.customer_id
        ) AS total_customers,

        ROUND(
            SUM(o.net_sales), 2
        ) AS total_revenue

    FROM orders o

    JOIN customers c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'COMPLETED'

    GROUP BY c.city

    ORDER BY total_revenue DESC
    