with source as
(
    select * from {{ ref('orders_with_nulls') }}
),
cleaned as
(
    select
        order_id,
        coalesce(customer_id, 'GUEST') as amount,
        coalesce(amount, 0.00) as amount,
        order_date,
        coalesce(status, 'unknown') as status
    from source
    where order_date is not null
)
select *
from cleaned