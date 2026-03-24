{{ config(materialized='view') }}

with src as (
    select *
    from {{ ref('stg_customer_organization') }}
),

cleaned as (
    select
        customer_id,
        customer_organization_business_name as customer_name,
        country_code,
        customer_status,
        refresh_date,
        {{ dbt_utils.generate_surrogate_key(['customer_id']) }} as customer_sk
    from src
    where customer_organization_business_name is not null
)

select *
from cleaned