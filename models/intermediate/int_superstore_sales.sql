with superstore as (

    select *
    from {{ ref('stg_superstore_raw') }}

),

enriched as (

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
        sales * quantity as gross_sales_estimated,
        case
            when profit > 0 then 'profit'
            when profit < 0 then 'loss'
            else 'break_even'
        end as profit_status,
        case
            when discount >= 0.30 then 'high_discount'
            when discount >= 0.10 then 'medium_discount'
            else 'low_discount'
        end as discount_level

    from superstore

)

select * from enriched