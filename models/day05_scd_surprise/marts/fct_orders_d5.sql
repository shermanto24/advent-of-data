with int_customers as
(
    select * from {{ ref('int_customers_d5') }}
),
stg_orders as
(
    select * from {{ ref('stg_orders_d5') }}
),
orders_final as
(
    select
        order_id,
        i.customer_id,
        name,
        amount,
        order_date,
        city,
        tier
    from int_customers as i
        inner join stg_orders as s
            on i.customer_id = s.customer_id
            and order_date between valid_from and coalesce(valid_to, date '9999-12-31')
)
select * from orders_final
