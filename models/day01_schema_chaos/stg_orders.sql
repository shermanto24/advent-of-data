with source as
(
    select * from {{ ref('raw_orders') }}
),
csv_rows as
(
    select
        split_part(raw_data, ',', 1) as order_id,
        split_part(raw_data, ',', 2) as customer_id,
        split_part(raw_data, ',', 3) as amount,
        split_part(raw_data, ',', 4) as timestamp,
        'legacy' as source_format
    from source
    where not starts_with(raw_data, '{')
),
json_rows as
(
    select
        try_cast(raw_data as json) ->> 'order_id' as order_id,
        try_cast(raw_data as json) ->> 'customer_id' as customer_id,
        try_cast(raw_data as json) ->> 'amount' as amount,
        try_cast(raw_data as json) ->> 'timestamp' as timestamp,
        'json_v2' as source_format
    from source
    where starts_with(raw_data, '{')
),
final as
(
    select * from csv_rows
    union all
    select * from json_rows
)
select *
from final