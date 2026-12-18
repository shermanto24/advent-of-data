select
    order_id,
    amount
from {{ ref('stg_orders_d6') }}
where
    amount < 0 and
    status != 'refunded'