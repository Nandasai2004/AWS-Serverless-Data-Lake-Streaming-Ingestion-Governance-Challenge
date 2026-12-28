
    SELECT
        product_id,

        SUM(quantity) AS total_quantity,

        COUNT(*) AS total_orders,

        ROUND(
            SUM(net_sales), 2
        ) AS total_net_sales

    FROM orders

    WHERE order_status = 'COMPLETED'

    GROUP BY product_id

    ORDER BY total_net_sales DESC

    LIMIT 10
    