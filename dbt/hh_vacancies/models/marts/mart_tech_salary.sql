with base as (
    select vacancy_id, published_year, salary_rub
    from {{ ref('fct_vacancy') }}
    where is_it_core and country_name = 'Россия'
      and salary_currency = 'RUR' and salary_rub is not null
),
tech as (
    select distinct vacancy_id, tech, category
    from {{ ref('stg_vacancy_tech') }}
),
year_median as (
    select published_year,
           percentile_cont(0.5) within group (order by salary_rub) as median_year_rub
    from base
    group by 1
)
select
    b.published_year,
    t.tech,
    t.category,
    count(*) as vacancies_with_salary,
    percentile_cont(0.5) within group (order by b.salary_rub) as median_salary_rub,
    y.median_year_rub,
        round(((percentile_cont(0.5) within group (order by b.salary_rub) / y.median_year_rub - 1) * 100)::numeric, 1) as premium_pct
from base b
join tech t on t.vacancy_id = b.vacancy_id
join year_median y on y.published_year = b.published_year
group by b.published_year, t.tech, t.category, y.median_year_rub
having count(*) >= 30