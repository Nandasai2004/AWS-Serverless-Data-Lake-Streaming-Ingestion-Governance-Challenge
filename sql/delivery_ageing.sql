
    SELECT
        o.order_id,
        o.order_timestamp,
        d.delivery_status,

        d.event_timestamp
            AS latest_delivery_event,

        DATE_DIFF(
            'hour',
            d.event_timestamp,
            CURRENT_TIMESTAMP
        ) AS status_age_hours,

        DATE_DIFF(
            'hour',
            o.order_timestamp,
            CURRENT_TIMESTAMP
        ) AS order_age_hours

    FROM orders o

    JOIN latest_deliveries d
        ON o.order_id = d.order_id

    WHERE d.delivery_status NOT IN (
        'DELIVERED', 'CANCELLED'
    )

    AND o.order_status = 'COMPLETED'

    ORDER BY status_age_hours DESC
    