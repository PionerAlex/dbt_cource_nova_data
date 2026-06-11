{{
    config(
        materialized = 'table',
        schema = 'staging'
    )
}}


select 
    brand_name,
    model,
    price,
    processor_brand,
    num_cores,
    processor_speed,
    battery_capacity
from {{ source('smartphone_catalog', 'smartphone_cleaned_v5') }}