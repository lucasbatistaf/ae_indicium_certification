{{ 
config(
    tags=['staging', 'order_detail'],
    unique_key='order_id'
) 
}}

with 
    source as (
        select
            `Salesorderdetail.Salesorderid`::string as order_id
            , `Salesorderdetail.Salesorderdetailid`::string as order_detail_id
            , `Salesorderdetail.Productid`::string as product_id
            , `Salesorderdetail.Orderqty` as order_qty
            ,  {{ round_float('`Salesorderdetail.Unitprice`') }} as unit_price
            ,  {{ round_float('`Salesorderdetail.Unitpricediscount`') }} as unit_discount
        from {{ source('ae_indicium', 'sales_order_detail') }}
    )

select *
from source