{{ 
config(
    tags=['marts', 'dimension', 'dates'],
    unique_key='date_id'
) 
}}

with
    dates as (
        select *
        from {{ ref('date_seed') }}
    )

select
    {{ dbt_utils.generate_surrogate_key(['date_id']) }} as surrogate_key
    , date_id
    , date::date
    , day
    , month
    , month_name
    , year
    , quarter
    , semester
    , weekday
from dates