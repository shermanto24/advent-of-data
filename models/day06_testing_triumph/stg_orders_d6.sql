with source as
(
    select * from {{ ref('raw_orders_testing') }}
)
select * from source