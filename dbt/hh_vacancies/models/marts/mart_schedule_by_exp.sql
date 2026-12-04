{{ config(materialized='table') }}

select
    published_year,
    experience_name,
    schedule_name,
    count(*) as vacancies_with_salary,
    percentile_cont(0.5) within group (order by salary_rub) as median_salary_rub
from {{ ref('fct_vacancy') }}
where is_it_core and country_name = 'Россия'
  and salary_currency = 'RUR' and salary_rub is not null
  and experience_name in ('От 1 года до 3 лет', 'От 3 до 6 лет')
  and schedule_name in ('Полный день', 'Удаленная работа', 'Гибкий график')
group by 1, 2, 3
having count(*) >= 30