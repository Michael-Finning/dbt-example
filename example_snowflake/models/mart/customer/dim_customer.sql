{{ config(
    materialized='table',
    unique_key='customer_sk'
) }}

with base as (
    select *
    from {{ ref('int_customers') }}
)

select
    customer_sk,
    customer_id,
    customer_name,
    customer_status,
    refresh_date
from base