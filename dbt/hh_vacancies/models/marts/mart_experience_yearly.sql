with base as (
    select published_year, experience_name,
           case when salary_currency = 'RUR' then salary_rub end as salary_rur
    from {{ ref('fct_vacancy') }}
    where is_it_core and country_name = 'Россия'
)
select
    published_year,
    experience_name,
    count(*) as vacancies,
    round(100.0 * count(*) / sum(count(*)) over (partition by published_year), 2) as share_pct,
    count(salary_rur) as vacancies_with_salary,
    case when count(salary_rur) >= 30
         then percentile_cont(0.5) within group (order by salary_rur) end as median_salary_rub
from base
group by 1, 2