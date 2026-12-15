with source as
(
    select * from {{ ref('raw_orders_dupes') }}
),
orders_numbered as
(
    select
        *,
        row_number() over (partition by order_id order by received_at asc) as rn
    from source
),
orders_deduped as
(
    select * exclude rn
    from orders_numbered
    where rn = 1
)
select *
from orders_deduped