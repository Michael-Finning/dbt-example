{{ config(materialized = 'view') }}

with src as (
    select
        asset_serial_number,
        exception_description,
        exception_severity_type,
        exception_generation_timestamp,
        region_code,
        dealer_code,
        subscription_party_type,
        subscription_status_code
    from {{ ref('stg_foresight_exceptions') }}
),

cleaned as (
    select
        asset_serial_number,
        exception_description,
        exception_severity_type,
        exception_generation_timestamp,
        cast(exception_generation_timestamp as date) as exception_generation_date,
        COALESCE(region_code, 'UNKNOWN') as region_clean,
        dealer_code,
        TRIM(subscription_party_type) as dealer_type_clean,
        TRIM(subscription_status_code) as asset_status_clean,
        
        case
            when exception_severity_type = 'CRITICAL' then 1
            else 0
        end as is_critical_flag,

        {{ dbt_utils.generate_surrogate_key([
            'asset_serial_number',
            'exception_generation_timestamp'
        ]) }} as asset_status_sk
    from src
)


select *
from cleaned