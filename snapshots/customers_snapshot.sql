{% snapshot customers_snapshot %}

{{
    config(
      target_schema='snapshots',
      unique_key='customer_id',
      strategy='timestamp',
      updated_at='customer_created_at'
    )
}}

select * from {{ ref('stg_customers') }}

{% endsnapshot %}
