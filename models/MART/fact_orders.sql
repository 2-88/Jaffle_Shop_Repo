
{{ config(
    schema='customer_and_order',
    materialized='increamental'
) }}

WITH fact_orders AS (

    SELECT
        customer_id,
        order_id,
        DATEDIFF(DAY, first_order_date, most_recent_order_date) AS recency,
        number_of_orders AS frequency,
        SUM(amount) AS amount

    FROM {{ ref('DIM_Customers') }}

    GROUP BY
        customer_id,
        order_id,
        first_order_date,
        most_recent_order_date,
        number_of_orders

)

SELECT *
FROM fact_orders
{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where first_order_date > (select max(first_order_date) from {{ this }}) 
{% endif %}
