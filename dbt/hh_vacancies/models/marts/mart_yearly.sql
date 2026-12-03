{{ config(materialized='table') }}
select
    published_year,
    country_name,
    count(*) as vacancies,
    count(salary_rub) as vacancies_with_salary,
    percentile_cont(0.5) within group (order by salary_rub) as median_salary_rub
from {{ ref('fct_vacancy') }}
where is_it_core
group by published_year, country_name