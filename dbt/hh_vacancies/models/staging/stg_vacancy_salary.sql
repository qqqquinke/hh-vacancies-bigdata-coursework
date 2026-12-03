{{ config(materialized='table') }}
with base as (
    select
        vacancy_id,
        published_year,
        published_at::date as published_date,
        salary_currency,
        salary_gross,
        coalesce((salary_from + salary_to) / 2, salary_from, salary_to) as salary_mid
    from {{ ref('stg_vacancies') }}
    where salary_currency is not null
)
select
    b.vacancy_id,
    b.published_year,
    b.salary_currency,
    b.salary_gross,
    b.salary_mid as salary_mid_orig,
    case
        when b.salary_mid is null then null
        when b.salary_currency = 'RUR' then b.salary_mid
        when b.salary_currency = 'BYR' then
            b.salary_mid * r.rub_per_unit
            * case when b.published_date < date '2016-07-01' then 10000 else 1 end
        when b.salary_currency in ('USD','EUR','KZT','UAH') then b.salary_mid * r.rub_per_unit
        else null
    end as salary_rub
from base b
left join {{ ref('stg_rates_daily') }} r
    on r.currency = b.salary_currency
   and r.rate_date = b.published_date