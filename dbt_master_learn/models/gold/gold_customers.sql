select customer_id,customer_name from {{ ref('silver_cust_scd') }}
where year(dbt_valid_to) = 9999
