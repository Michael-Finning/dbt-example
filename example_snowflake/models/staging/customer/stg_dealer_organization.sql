
{{ config(
    materialized = 'table',
    transient = true
) }}


with source as (
    select *
    from {{ source('raw_customer', 'DEALER_CUSTOMER_ORGANIZATION') }}
),

renamed as (
    select
        dealer_customer_identifier               as dealer_code,
        dealer_customer_number                   as dealer_customer_number,
        report_to_dealer_code                    as report_to_dealer_code,
        authoring_dealer_code                    as authoring_dealer_code,
        dealer_customer_business_name            as dealer_customer_business_name,
        dealer_customer_alternate_name           as dealer_customer_alternate_name,
        key_cat_account_number                   as key_cat_account_number,
        customer_organization_identifier         as customer_organization_identifier,
        parent_dealer_customer_number            as parent_dealer_customer_number,
        customer_type_code                       as customer_type_code,
        address_type                             as address_type,
        address_line_1                           as address_line_1,
        address_line_2                           as address_line_2,
        address_line_3                           as address_line_3,
        city_name                                as city_name,
        state_or_province_name                   as state_or_province_name,
        state_or_province_abbreviation           as state_or_province_abbreviation,
        postal_code                              as postal_code,
        country_code                             as country_code,
        country_name                             as country_name,
        phone_type                               as phone_type,
        phone_number                             as phone_number,
        international_dialing_code               as international_dialing_code,
        extension_number                         as extension_number,
        email_type                               as email_type,
        email_address                            as email_address,
        customer_status                          as customer_status,
        customer_status_change_reason            as customer_status_change_reason,
        primary_store_number                     as primary_store_number,

        region_code                              as region_code,
        top_level_dealer_customer_identifier     as top_level_dealer_customer_identifier,
        top_level_dealer_customer_number         as top_level_dealer_customer_number,
        top_level_dealer_customer_business_name  as top_level_dealer_customer_business_name,

        -- convert timestamp to date
        cast(refresh_timestamp as date)          as refresh_date,

        source                                   as source
    from source
)

select *
from renamed