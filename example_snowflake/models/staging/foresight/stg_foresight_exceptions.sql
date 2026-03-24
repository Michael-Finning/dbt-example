{{ config(materialized = "view") }}

with source as (
    select *
    from {{ source('raw_foresight', 'FORESIGHT_EXCEPTION_DETAILS') }}
),

renamed as (

    select
        subscription_party_type                        as subscription_party_type,
        subscription_begin_date                        as subscription_begin_date,
        subscription_status_code                       as subscription_status_code,
        subscription_dealer_name                       as subscription_dealer_name,
        subscription_organization_code                 as subscription_organization_code,

        primary_customer_identifier                    as primary_customer_identifier,
        asset_serial_number                            as asset_serial_number,
        standard_manufacturer_code                     as standard_manufacturer_code,
        product_family_code                            as product_family_code,
        product_family_description                     as product_family_description,

        sales_model_number                             as sales_model_number,
        sales_model_and_modifier_number                as sales_model_and_modifier_number,
        base_sales_model_number                        as base_sales_model_number,
        site_name                                      as site_name,
        asset_timezone_identifier                      as asset_timezone_identifier,

        organization_identifier                        as organization_identifier,
        smcs_code                                      as smcs_code,
        smcs_description                               as smcs_description,

        exception_identifier                           as exception_identifier,
        exception_description                          as exception_description,
        exception_configuration_identifier             as exception_configuration_identifier,
        exception_generation_timestamp                 as exception_generation_timestamp,
        exception_priority_value                       as exception_priority_value,
        exception_rollup_key                           as exception_rollup_key,
        exception_severity_type                        as exception_severity_type,
        exception_template_name                        as exception_template_name,
        exception_url                                  as exception_url,

        master_channel_name_list                       as master_channel_name_list,
        master_service_meter_hours_measurement         as master_service_meter_hours_measurement,

        record_operation_code                          as record_operation_code,
        primary_key                                    as primary_key,
        dealer_code                                    as dealer_code,

        region_code                                    as region_code,
        source                                         as source,
        source_manufacturer_code                       as source_manufacturer_code,
        source_type                                    as source_type,
        source_event_timestamp                         as source_event_timestamp,

        -- timestamps → dates
        cast(exception_generation_timestamp as date)   as exception_generation_date,
        cast(last_update_timestamp as date)            as last_update_date,
        cast(source_event_timestamp as date)           as source_event_date

    from source
)

select *
from renamed