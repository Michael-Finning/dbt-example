{{ config(materialized = "view") }}

with source as (
    select *
    from {{ source('raw_foresight', 'FORESIGHT_ASSET_COMPONENT_HEALTH_STATUS') }}
),

renamed as (
    select
        asset_serial_number                                    as asset_serial_number,
        standard_manufacturer_code                             as standard_manufacturer_code,
        asset_identifier                                       as asset_identifier,
        asset_alternate_name                                   as asset_alternate_name,
        primary_customer_identifier                            as primary_customer_identifier,
        subscription_party_type                                as subscription_party_type,
        subscription_begin_date                                as subscription_begin_date,
        subscription_status_code                               as subscription_status_code,
        organization_asset_component_health_status_identifier  as organization_asset_component_health_status_identifier,
        primary_asset_component_slot_identifier                as primary_asset_component_slot_identifier,
        primary_mapped_smcs_code                               as primary_mapped_smcs_code,
        asset_component_position_code                          as asset_component_position_code,
        component_name                                         as component_name,
        asset_component_composite_description_code            as asset_component_composite_description_code,
        component_manufacturer_code                            as component_manufacturer_code,
        primary_component_serial_number                        as primary_component_serial_number,
        asset_component_create_ts                              as asset_component_create_ts,
        asset_component_created_by_identifier                  as asset_component_created_by_identifier,
        primary_component_health_status_code                   as primary_component_health_status_code,
        translation_value                                      as translation_value,
        asset_timezone_identifier                              as asset_timezone_identifier,
        record_operation_code                                  as record_operation_code,
        component_health_status_note_preview_text              as component_health_status_note_preview_text,
        component_health_status_note                           as component_health_status_note,
        primary_key                                            as primary_key,
        dealer_code                                            as dealer_code,
        component_smu_reading                                  as component_smu_reading,

        region_code                                            as region_code,
        source                                                 as source,
        customer_name                                            as customer_name,

        -- Convert timestamp to date
        cast(last_update_timestamp as date)                    as last_update_date

    from source
)

select *
from renamed