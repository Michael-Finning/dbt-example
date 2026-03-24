{{ config(materialized = "view") }}

with source as (
    select * 
    from {{ source('raw_customer', 'CUSTOMER_ORGANIZATION') }}
),

renamed as (
    select
        customer_organization_identifier        as customer_id,
        customer_organization_business_name     as customer_organization_business_name,
        customer_organization_alternate_name    as customer_organization_alternate_name,
        top_level_indicator                     as top_level_indicator,
        parent_organization_identifier          as parent_organization_identifier,
        managed_account_indicator               as managed_account_indicator,
        address_type                            as address_type,
        address_line_1                          as address_line_1,
        address_line_2                          as address_line_2,
        address_line_3                          as address_line_3,
        city_name                               as city_name,
        state_or_province_name                  as state_or_province_name,
        state_or_province_abbreviation          as state_or_province_abbreviation,
        postal_code                             as postal_code,
        country_code                            as country_code,
        country_name                            as country_name,
        phone_type                              as phone_type,
        phone_number                            as phone_number,
        international_dialing_code              as international_dialing_code,
        extension_number                        as extension_number,
        email_type                              as email_type,
        email_address                           as email_address,
        customer_status                         as customer_status,
        customer_status_change_reason           as customer_status_change_reason,

        -- convert timestamp to date
        cast(refresh_timestamp as date)         as refresh_date,

        source                                  as source
    from source
)

select *
from renamed
