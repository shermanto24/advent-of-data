with source as
(
    select * from {{ ref('orders_with_latency') }}
),
late_orders as
(
    select
        order_id,
        order_date,
        received_at::date as received_at,
        datediff('day', order_date, received_at::date) as days_late
    from source
    where days_late > 1
)
select *
from late_orders