
    WITH source_times AS (

        SELECT
            'orders' AS source,
            MAX(order_timestamp) AS latest_event
        FROM orders

        UNION ALL

        SELECT
            'payments',
            MAX(payment_timestamp)
        FROM payments

        UNION ALL

        SELECT
            'inventory',
            MAX(event_timestamp)
        FROM inventory

        UNION ALL

        SELECT
            'deliveries',
            MAX(event_timestamp)
        FROM deliveries
    )

    SELECT
        source,
        latest_event,

        CURRENT_TIMESTAMP AS checked_at,

        DATE_DIFF(
            'hour',
            latest_event,
            CURRENT_TIMESTAMP
        ) AS freshness_hours

    FROM source_times
    