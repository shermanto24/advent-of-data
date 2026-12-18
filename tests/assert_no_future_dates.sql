select
    order_id,
    order_date
from {{ ref('stg_orders_d6') }}
where order_date > current_date