{{ config(
    schema='customer_and_order'
) }}

With orders as (

    select
        id as order_id,
        customer as customer_id,
        ordered_at as loaded_at,
        order_totalL as amount

    from {{source('store_source','raw_orders')}}

)

select*
from orders