{{
    config(
        materialized='table',
        schema='smartphones'
    )
}}

SELECT 
    processor_brand,
    num_cores,
    combination_count
FROM {{ ref('int__smartphones_combination') }}
ORDER BY num_cores DESC
LIMIT 10
    
