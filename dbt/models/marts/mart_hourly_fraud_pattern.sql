{{
    config(
        materialized='table'
    )
}}

with transactions as (
    select * from {{ ref('stg_transactions') }}
),

hourly_pattern as (
    select
        day_of_week,
        hour_of_day,
        count(*) as total_transactions,
        sum(is_fraud) as fraud_count,
        round(sum(is_fraud) * 100.0 / count(*), 2) as fraud_rate,
        sum(amount) as total_amount,
        avg(amount) as avg_amount,
        {{ risk_level('round(sum(is_fraud) * 100.0 / count(*), 2)') }} as risk_level,
        case day_of_week
            when 1 then 'Monday'
            when 2 then 'Tuesday'
            when 3 then 'Wednesday'
            when 4 then 'Thursday'
            when 5 then 'Friday'
            when 6 then 'Saturday'
            when 7 then 'Sunday'
        end as day_name,
        case
            when hour_of_day between 0 and 5 then 'Night'
            when hour_of_day between 6 and 11 then 'Morning'
            when hour_of_day between 12 and 17 then 'Afternoon'
            else 'Evening'
        end as time_of_day
    from transactions
    group by day_of_week, hour_of_day
    order by day_of_week, hour_of_day
)

select * from hourly_pattern
