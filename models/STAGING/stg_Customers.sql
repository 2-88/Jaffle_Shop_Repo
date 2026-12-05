{{ config(
    schema='customer_and_order'
) }}

with customers as (

    select
        id as customer_id,
        name as customer_name

    from {{source('store_source', 'raw_customers')}}
    where id IS NOT NULL

)

select* 
from customers