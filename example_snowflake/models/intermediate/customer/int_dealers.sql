{{ config(materialized='view') }}

with src as (
    select *
    from {{ ref('stg_dealer_organization') }}
),

cleaned as (
    select
        dealer_code                                  as dealer_code,
        region_code                                  as region_code,
        country_code                                 as country_code,
        dealer_customer_business_name                as company_name,
        customer_status                              as customer_status,

        {{ dbt_utils.generate_surrogate_key(['dealer_code']) }} as dealer_sk
    from src
    where dealer_customer_business_name is not null
)

select *
from cleaned