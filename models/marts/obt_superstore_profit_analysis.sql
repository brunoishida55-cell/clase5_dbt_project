{{ config(
    materialized='table'
) }}

with sales_data as (

    select *
    from {{ ref('int_superstore_sales') }}

),

final as (

    select
        order_id,
        order_date,
        ship_date,
        ship_mode,
        customer_id,
        customer_name,
        segment,
        country,
        city,
        state,
        postal_code,
        region,
        category,
        sub_category,
        product_id,
        product_name,
        sales,
        quantity,
        discount,
        profit,
        gross_sales_estimated,
        profit_status,
        discount_level,
        case
            when sales >= 500 then 'high_value_order'
            when sales >= 100 then 'medium_value_order'
            else 'low_value_order'
        end as order_value_band

    from sales_data

)

select * from final