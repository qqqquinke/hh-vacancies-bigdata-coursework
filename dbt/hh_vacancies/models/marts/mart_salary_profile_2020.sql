{{ config(materialized='table', grants={'select': ['superset_user']}) }}

with base as (
    select
        f.vacancy_id,
        f.salary_rub,
        f.salary_currency,
        f.experience_name,
        'programmer' = any(string_to_array(v.prof_classes_found, ' ')) as is_programmer
    from {{ ref('fct_vacancy') }} f
    join {{ ref('stg_vacancies') }} v using (vacancy_id)
    where f.published_year = 2020
      and f.country_name = 'Россия'
      and f.is_it_core
), cohorts as (
    select
        c.sort_order,
        c.cohort,
        b.vacancy_id,
        b.salary_rub,
        b.salary_currency
    from base b
    cross join lateral (values
        (1, 'Всё IT-ядро', true),
        (2, 'Разработчики', b.is_programmer),
        (3, 'Опыт 3–6 лет', b.experience_name = 'От 3 до 6 лет'),
        (4, 'Разработчики, 3–6 лет', b.is_programmer and b.experience_name = 'От 3 до 6 лет')
    ) as c(sort_order, cohort, included)
    where c.included
)
select
    sort_order,
    cohort,
    count(*)::bigint as vacancies,
    count(salary_rub) filter (where salary_currency = 'RUR')::bigint as vacancies_with_salary,
    round(100.0 * count(salary_rub) filter (where salary_currency = 'RUR') / nullif(count(*), 0), 1) as salary_coverage_pct,
    percentile_cont(0.25) within group (order by salary_rub)
        filter (where salary_currency = 'RUR') as p25_salary_rub,
    percentile_cont(0.5) within group (order by salary_rub)
        filter (where salary_currency = 'RUR') as median_salary_rub,
    percentile_cont(0.75) within group (order by salary_rub)
        filter (where salary_currency = 'RUR') as p75_salary_rub
from cohorts
group by sort_order, cohort
