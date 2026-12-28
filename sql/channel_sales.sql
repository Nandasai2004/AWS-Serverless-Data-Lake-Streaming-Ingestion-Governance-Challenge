
    SELECT
        channel,

        COUNT(*) AS total_orders,

        SUM(quantity) AS total_quantity,

        ROUND(
            SUM(net_sales), 2
        ) AS total_revenue,

        ROUND(
            100.0 * SUM(net_sales) /
            NULLIF(
                SUM(SUM(net_sales)) OVER (),
                0
            ),
            2
        ) AS revenue_percentage

    FROM orders

    WHERE order_status = 'COMPLETED'

    GROUP BY channel

    ORDER BY total_revenue DESC
    