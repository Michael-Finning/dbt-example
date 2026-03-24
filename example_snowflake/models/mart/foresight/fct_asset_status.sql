{{ config(
    materialized = "table",
    unique_key = "asset_status_sk"
) }}

with base as (
    select *
    from {{ ref('int_asset_status') }}
),

deduped as (
    select
        asset_status_sk,
        dealer_type_clean,
        asset_status_clean,
        region_clean,
        asset_serial_number,
        is_critical_flag,

        -- time breakdown
        extract(year from exception_generation_date)      as event_year,
        extract(month from exception_generation_date)     as event_month,
        extract(quarter from exception_generation_date)   as event_quarter

    from ({{ dbt_utils.deduplicate(
        relation=ref('int_asset_status'),
        partition_by='asset_serial_number',
        order_by='exception_generation_date desc'
    ) }})
)

select *
from deduped
