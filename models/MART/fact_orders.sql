
{{ config(
    schema='customer_and_order',
    materialized='table'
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
