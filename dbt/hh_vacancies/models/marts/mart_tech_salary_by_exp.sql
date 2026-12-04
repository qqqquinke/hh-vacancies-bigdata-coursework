{{ config(materialized='table') }}

with base as (
    select vacancy_id, published_year, experience_name, salary_rub
    from {{ ref('fct_vacancy') }}
    where is_it_core and country_name = 'Россия'
      and salary_currency = 'RUR' and salary_rub is not null
      and experience_name in ('От 1 года до 3 лет', 'От 3 до 6 лет')
),

tech as (
    select distinct vacancy_id, tech, category
    from {{ ref('stg_vacancy_tech') }}
),

group_median as (
    select published_year, experience_name,
           percentile_cont(0.5) within group (order by salary_rub) as median_group_rub
    from base
    group by 1, 2
)

select
    b.published_year,
    b.experience_name,
    t.tech,
    t.category,
    count(*) as vacancies_with_salary,
    percentile_cont(0.5) within group (order by b.salary_rub) as median_salary_rub,
    g.median_group_rub,
    round(((percentile_cont(0.5) within group (order by b.salary_rub) / g.median_group_rub - 1) * 100)::numeric, 1) as premium_pct
from base b
join tech t on t.vacancy_id = b.vacancy_id
join group_median g on g.published_year = b.published_year and g.experience_name = b.experience_name
group by b.published_year, b.experience_name, t.tech, t.category, g.median_group_rub
having count(*) >= 30