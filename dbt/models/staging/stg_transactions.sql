with source as (
    select * from {{ source('transactions_db', 'transactions') }}
),

cleaned as (
    select
        transaction_time,
        toDate(transaction_time) as transaction_date,
        toDayOfWeek(transaction_time) as day_of_week,
        toHour(transaction_time) as hour_of_day,
        trim(merch) as merchant,
        trim(cat_id) as category,
        toFloat64(amount) as amount,
        {{ amount_bucket('amount') }} as amount_bucket,
        concat(trim(name_1), ' ', trim(name_2)) as customer_name,
        trim(name_1) as first_name,
        trim(name_2) as last_name,
        upper(trim(gender)) as gender,
        trim(street) as street,
        trim(one_city) as city,
        upper(trim(us_state)) as state,
        trim(post_code) as postal_code,
        toFloat64(lat) as customer_lat,
        toFloat64(lon) as customer_lon,
        toInt64(population_city) as city_population,
        trim(jobs) as occupation,
        toFloat64(merchant_lat) as merchant_lat,
        toFloat64(merchant_lon) as merchant_lon,
        toUInt8(target) as is_fraud
    from source
)

select * from cleaned
