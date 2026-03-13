{{
  config(
    materialized = 'incremental'
    )
}}

select *
from {{ source('source', 'sales') }}
{% if is_incremental() %}
  where updated_at > (select coalesce(max(updated_at), '1900-01-01') from {{ this }})
{% endif %}