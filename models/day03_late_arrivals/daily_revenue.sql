with source as 
(
    select * from {{ ref('orders_with_latency') }}
),
daily_revenue as
(
    select
        order_date,
        sum(amount) as revenue,
        count(*) as order_count
    from source
    group by order_date
)
select *
from daily_revenue