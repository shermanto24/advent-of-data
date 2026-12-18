with source as
(
    select * from {{ ref('customers_history') }}
)
select * from source