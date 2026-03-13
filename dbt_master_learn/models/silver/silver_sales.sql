{{
  config(
    materialized = 'incremental'
    )
}}

select s.*,p.price,{{ multiply('p.price', 's.quantity') }} as total_price
from {{ref("bronze_sales")}} as s
left join {{ref("bronze_products")}} as p on s.product_id = p.product_id
{% if is_incremental() %}
  where s.updated_at > (select coalesce(max(updated_at), '1900-01-01') from {{ this }})
{% endif %}