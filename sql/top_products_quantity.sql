
    SELECT
        product_id,

        SUM(quantity) AS total_quantity,

        ROUND(
            SUM(net_sales), 2
        ) AS total_net_sales

    FROM orders

    WHERE order_status = 'COMPLETED'

    GROUP BY product_id

    ORDER BY total_quantity DESC

    LIMIT 10
    