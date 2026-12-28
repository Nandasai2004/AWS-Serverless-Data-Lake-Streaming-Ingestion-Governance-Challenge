
    SELECT
        o.order_id,
        o.customer_id,
        o.channel,
        o.net_sales,
        o.order_status

    FROM orders o

    WHERE o.order_status = 'COMPLETED'

    AND NOT EXISTS (

        SELECT 1

        FROM payments p

        WHERE p.order_id = o.order_id

        AND p.payment_status IN (
            'SUCCESS', 'COMPLETED'
        )

        AND p.payment_amount > 0
    )
    