{{ config(
    materialized='table',
    unique_key='dealer_sk'
) }}

with base as (
    select *
    from {{ ref('int_dealers') }}
)

select
    dealer_sk,
    dealer_code,
    region_code,
    country_code,
    company_name,
    customer_status
from base