{{ config(
    materialized = "table",
    unique_key = "asset_assignment_sk"
) }}

with src as (
    select *
    from {{ ref('int_asset_assignment') }}
),

-- Deduplicate the dataset using dbt_utils
deduped as (
    select
        {{ dbt_utils.generate_surrogate_key([
            'asset_serial_number',
            'customer_name_clean',
            'primary_component_health_status_code'
        ]) }}                                      as asset_assignment_sk,

        asset_serial_number,
        manufacturer_code,
        dealer_code,
        customer_name_clean,
        region_code,
        primary_component_health_status_code,

        -- conforming dimensions
        date_trunc('day', last_update_date) as refresh_date,
        extract(year from refresh_date)              as refresh_year,
        extract(month from refresh_date)             as refresh_month,
        extract(quarter from refresh_date)           as refresh_quarter,

        -- Example: asset age categorization (fake logic, adjust if needed)
        case
            when component_smu_reading < 1000 then 'NEW'
            when component_smu_reading between 1000 and 5000 then 'IN USE'
            else 'HIGH USAGE'
        end as usage_category

    from src
)

select *
from deduped