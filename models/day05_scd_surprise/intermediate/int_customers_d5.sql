with customers_next_effective as
(
    select
        *,
        lead(effective_date) over (partition by customer_id order by effective_date) as next_effective
    from {{ ref('stg_customers_history_d5') }}
),
customers_scd2 as
(
    select
        customer_id,
        name,
        city,
        tier,
        effective_date as valid_from,
        if(next_effective is not null, next_effective - interval 1 day, null) as valid_to
    from customers_next_effective
)
select * from customers_scd2