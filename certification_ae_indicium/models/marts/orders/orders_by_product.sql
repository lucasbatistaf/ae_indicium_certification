{{ 
config(
    tags=['marts', 'presentation', 'orders_by_product'],
    materialized='materialized_view',
    unique_key='order_id'
) 
}}  

select 
    dim_dates.date as date
    , dim_order_details.order_id as order_id
    , dim_order_details.order_status as order_status
    , dim_products.product_name as product_name
    , dim_customers.person_name as customer_name
    , dim_locations.city_name as city_name
    , dim_locations.state_province_name as state_name
    , dim_locations.country_name as country_name
    , dim_order_details.credit_card_type as credit_card_type
    , dim_order_details.sales_reason_name as sales_reason_name
    , dim_order_details.sales_reason_type as sales_reason_type
    , fct_sales_orders.quantity as quantity
    , fct_sales_orders.unit_price as unit_price
    , round((unit_price * quantity), 2) as total_price
    , fct_sales_orders.unit_discount as unit_discount
    , round(total_price * (1 - fct_sales_orders.unit_discount), 2) as total_price_discount
from {{ ref('fct_sales_orders') }} as fct_sales_orders
left join {{ ref('dim_order_details') }} as dim_order_details on fct_sales_orders.order_id = dim_order_details.surrogate_key
left join {{ ref('dim_products') }} as dim_products on fct_sales_orders.product_id = dim_products.surrogate_key
left join {{ ref('dim_customers') }} as dim_customers on fct_sales_orders.customer_id = dim_customers.surrogate_key
left join {{ ref('dim_locations') }} as dim_locations on fct_sales_orders.location_id = dim_locations.surrogate_key
left join {{ ref('dim_dates') }} as dim_dates on fct_sales_orders.date_id = dim_dates.surrogate_key