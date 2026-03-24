{{ config(materialized='table') }}

with base as (
    select
        asset_serial_number,
        standard_manufacturer_code,
        asset_identifier,
        component_name,
        customer_name,
        primary_component_health_status_code,
        dealer_code,
        component_smu_reading,
        region_code,
        last_update_date
    from {{ ref('stg_foresight_component') }}
),

cleaned as (
    select
        asset_serial_number,
        standard_manufacturer_code as manufacturer_code,
        asset_identifier,
        component_name,
        TRIM(customer_name) as customer_name_clean,
        dealer_code,
        region_code,
        primary_component_health_status_code,
        component_smu_reading,
        last_update_date,
        {{ dbt_utils.generate_surrogate_key(['asset_serial_number', 'component_name']) }} as asset_assignment_sk
    from base
)


select *
from cleaned