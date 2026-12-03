{{ config(materialized='table') }}
with cal as (
    select d::date as rate_date
    from generate_series('2006-01-01'::date, '2020-12-31'::date, interval '1 day') d
),
cur as (
    select distinct currency from {{ ref('cbr_rates') }} where currency <> 'BYN'
)
select c.currency, cal.rate_date, r.rub_per_unit
from cur c
cross join cal
left join lateral (
    select rub_per_unit
    from {{ ref('cbr_rates') }} r
    where r.currency = c.currency
      and r.rate_date::date <= cal.rate_date
    order by r.rate_date desc
    limit 1
) r on true