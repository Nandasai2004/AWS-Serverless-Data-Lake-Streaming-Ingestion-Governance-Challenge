
    SELECT
        o.order_id,
        o.customer_id,
        o.channel,
        o.order_timestamp,
        o.net_sales

    FROM orders o

    LEFT JOIN latest_deliveries d
        ON o.order_id = d.order_id

    WHERE d.order_id IS NULL

    AND o.order_status = 'COMPLETED'
    