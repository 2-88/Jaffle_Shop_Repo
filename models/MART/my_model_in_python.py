{{ config(
    schema='customer_and_order'
) }}
def model (dbt, session):

    dbt.config ( materialized="table")

    df= dbt.ref('stg_Customers')

    return df
