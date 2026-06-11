{{
    config(
        materialized='table',
        schema='smartphones'
    )
}}

SELECT 
    processor_brand,
    num_cores,
    battery_capacity,
    combination_count
FROM {{ ref('int__smartphones_combination') }}
ORDER BY combination_count DESC
LIMIT 10
    
