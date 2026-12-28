
    SELECT
        delivery_status,

        COUNT(*) AS total_orders,

        ROUND(
            COUNT(*) * 100.0 /
            SUM(COUNT(*)) OVER (),
            2
        ) AS percentage

    FROM latest_deliveries

    GROUP BY delivery_status

    ORDER BY total_orders DESC
    