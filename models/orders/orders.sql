{{ config(
    materialized='table'
) }}

WITH source_data AS (

    SELECT
        order_id,
        customer_name,
        product_name,
        quantity,
        price,
        order_date,
        status
    FROM dbt_cloud.raw_schema.orders

)

SELECT
    order_id,
    customer_name,
    product_name,
    quantity,
    price,
    order_date,
    status
FROM source_data