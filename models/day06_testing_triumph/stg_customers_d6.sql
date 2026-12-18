with source as
(
    select * from {{ ref('raw_customers_testing') }}
)
select * from source