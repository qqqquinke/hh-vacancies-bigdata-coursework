{{ config(materialized='table') }}

select
    published_year,
    country_name,
    count(salary_rub) as vacancies_with_salary,
    count(*) filter (where salary_currency in ('USD', 'EUR') and salary_rub is not null) as vacancies_usd_eur,
    round(
        100.0 * count(*) filter (where salary_currency in ('USD', 'EUR') and salary_rub is not null)
        / nullif(count(salary_rub), 0), 2
    ) as usd_eur_share_pct
from {{ ref('fct_vacancy') }}
where is_it_core
group by 1, 2