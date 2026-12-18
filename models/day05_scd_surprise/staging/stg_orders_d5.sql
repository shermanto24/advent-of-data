with source as
(
    select * from {{ ref('orders_dec') }}
)
select * from source