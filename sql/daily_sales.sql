
    SELECT
        CAST(o.order_date AS DATE) AS sales_date,
        o.channel,
        c.city,

        COUNT(*) AS total_orders,

        SUM(o.quantity) AS total_quantity,

        ROUND(
            SUM(o.gross_sales), 2
        ) AS gross_sales,

        ROUND(
            SUM(o.discount), 2
        ) AS total_discount,

        ROUND(
            SUM(o.net_sales), 2
        ) AS net_sales

    FROM orders o

    LEFT JOIN customers c
        ON o.customer_id = c.customer_id

    WHERE o.order_status = 'COMPLETED'

    GROUP BY
        sales_date,
        o.channel,
        c.city

    ORDER BY
        sales_date,
        net_sales DESC
    