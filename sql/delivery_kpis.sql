
    SELECT
        COUNT(*) AS orders_with_delivery,

        COUNT(
            CASE
                WHEN delivery_status = 'DELIVERED'
                THEN 1
            END
        ) AS delivered_orders,

        COUNT(
            CASE
                WHEN delivery_status = 'PENDING'
                THEN 1
            END
        ) AS pending_deliveries,

        COUNT(
            CASE
                WHEN delivery_status = 'FAILED'
                THEN 1
            END
        ) AS failed_deliveries,

        ROUND(
            100.0 * COUNT(
                CASE
                    WHEN delivery_status = 'DELIVERED'
                    THEN 1
                END
            ) / NULLIF(COUNT(*), 0),
            2
        ) AS delivery_success_rate

    FROM latest_deliveries
    