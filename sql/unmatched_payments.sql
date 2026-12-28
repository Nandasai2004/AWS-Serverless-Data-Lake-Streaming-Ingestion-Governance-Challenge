
    SELECT
        p.payment_id,
        p.order_id,
        p.payment_amount,
        p.payment_status,
        p.payment_method

    FROM payments p

    LEFT JOIN orders o
        ON p.order_id = o.order_id

    WHERE o.order_id IS NULL
    