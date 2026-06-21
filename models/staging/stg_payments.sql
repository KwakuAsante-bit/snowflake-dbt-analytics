with source as (
    select * from {{ ref('raw_payments') }}
),

renamed as (
    select
        payment_id,
        order_id,
        payment_method,
        payment_status,
        cast(payment_amount as numeric(12, 2)) as payment_amount,
        cast(payment_date as date) as payment_date
    from source
)

select * from renamed
