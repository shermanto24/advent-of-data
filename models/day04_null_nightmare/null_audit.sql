with source as
(
    select * from {{ ref('orders_with_nulls') }}
),
audit as
(
    select
        sum(customer_id is null) as customer_id,
        sum(amount is null) as amount,
        sum(order_date is null) as order_date,
        sum(status is null) as status
    from source
)
select *
from audit