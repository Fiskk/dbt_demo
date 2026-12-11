WITH daily_weather as (

select 

date(time) as daily_weather,
weather,
temp,
pressure,
humidity,
clouds

from {{ source('demo', 'weather') }}


),

daily_weather_agg as (

    select 
        daily_weather,
        weather,
        round(avg(temp), 2) as avg_temp,
        round(AVG(pressure), 2) as avg_pressure,
        round(AVG(humidity), 2) as avg_humidity,
        round(AVG(clouds), 2) as avg_clouds
    from daily_weather
    group by
        daily_weather,
        weather

    qualify ROW_NUMBER() OVER (Partition BY daily_weather order by count(weather) desc) =1
)


select * from daily_weather_agg