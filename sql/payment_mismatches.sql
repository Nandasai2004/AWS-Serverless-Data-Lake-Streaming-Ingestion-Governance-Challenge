
    WITH payment_totals AS (

        SELECT
            order_id,

            SUM(payment_amount)
                AS total_paid

        FROM payments

        WHERE payment_status IN (
            'SUCCESS', 'COMPLETED'
        )

        GROUP BY order_id
    )

    SELECT
        o.order_id,
        o.net_sales AS expected_amount,
        p.total_paid AS actual_amount,

        ROUND(
            p.total_paid - o.net_sales,
            2
        ) AS amount_difference

    FROM orders o

    JOIN payment_totals p
        ON o.order_id = p.order_id

    WHERE o.order_status = 'COMPLETED'

    AND ABS(
        p.total_paid - o.net_sales
    ) > 0.01

    ORDER BY
        ABS(amount_difference) DESC
    