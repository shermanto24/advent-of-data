with customers_scd2 as
(
    select * from {{ ref('int_customers_d5') }}
)
select * from customers_scd2