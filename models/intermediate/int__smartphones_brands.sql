{{
    config(
        materialized='table',
        schema='smartphones'
    )
}}

SELECT DISTINCT
    brand_name
FROM {{ ref('stg__smartphones') }}
GROUP BY brand_name
ORDER BY brand_name