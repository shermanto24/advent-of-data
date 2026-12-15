with source as
(
    select * from {{ ref('raw_orders_dupes') }}
),
dupe_orders as
(
    select
        order_id,
        count(*) as duplicate_count,
        min(received_at) as first_received,
        max(received_at) as last_received
    from source
    group by order_id
    having count(*) > 1
)
select *
from dupe_orders