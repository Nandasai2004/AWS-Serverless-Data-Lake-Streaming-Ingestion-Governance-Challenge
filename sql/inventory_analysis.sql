
    SELECT
        product_id,
        location_id,

        SUM(
            CASE
                WHEN stock_change > 0
                THEN stock_change
                ELSE 0
            END
        ) AS stock_received,

        SUM(
            CASE
                WHEN stock_change < 0
                THEN ABS(stock_change)
                ELSE 0
            END
        ) AS stock_removed,

        SUM(stock_change)
            AS net_stock_movement,

        COUNT(*) AS total_events

    FROM inventory

    GROUP BY
        product_id,
        location_id

    ORDER BY
        net_stock_movement DESC
    