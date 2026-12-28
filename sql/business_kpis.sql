
    SELECT
        COUNT(*) AS total_orders,

        COUNT(
            CASE
                WHEN order_status = 'COMPLETED'
                THEN 1
            END
        ) AS completed_orders,

        COUNT(DISTINCT customer_id)
            AS total_customers,

        COUNT(DISTINCT product_id)
            AS total_products,

        ROUND(
            SUM(
                CASE
                    WHEN order_status = 'COMPLETED'
                    THEN net_sales
                    ELSE 0
                END
            ), 2
        ) AS total_revenue,

        ROUND(
            AVG(
                CASE
                    WHEN order_status = 'COMPLETED'
                    THEN net_sales
                END
            ), 2
        ) AS average_order_value,

        ROUND(
            SUM(
                CASE
                    WHEN order_status = 'COMPLETED'
                    THEN discount
                    ELSE 0
                END
            ), 2
        ) AS total_discount

    FROM orders
    