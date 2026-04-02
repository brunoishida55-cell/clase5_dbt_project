with source as (

    select * 
    from {{ source('raw', 'superstore_raw') }}

),

renamed as (

    select
        order_id,
        try_cast(order_date as date) as order_date,
        try_cast(ship_date as date) as ship_date,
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
        profit

    from source

)

select * from renamed