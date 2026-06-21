with source as (
    select * from {{ ref('raw_customers') }}
),

renamed as (
    select
        customer_id,
        first_name,
        last_name,
        email,
        created_at as customer_created_at
    from source
)

select * from renamed
