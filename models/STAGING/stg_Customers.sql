{{ config(
    schema='jaffle_shop_Schema'
) }}

with customers as (

    select
        C1 as customer_id,
        C2 as customer_name

    from {{source('store_source', 'raw_customers')}}
    where C1 != 'id' -- exclude header row

)

select* 
from customers