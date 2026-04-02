with source as (

    select *
    from {{ source('raw', 'pokemon') }}

),

renamed as (

    select
        id as pokemon_id,
        name as pokemon_name,
        base_experience,
        height,
        weight,
        is_default,
        "order" as pokemon_order,
        species,
        sprites,
        stats,
        types

    from source

)

select * from renamed