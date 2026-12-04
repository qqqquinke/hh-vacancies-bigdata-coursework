{{ config(materialized='table') }}

select
    published_year,
    make_date(published_year, 1, 1) as year_start,
    country_name,
    case
        when is_it_core then 'IT-ядро'
        when is_it_extended then 'Только расширенное IT'
        else 'Не IT'
    end as segment,
    count(*) as vacancies,
    count(salary_rub) as vacancies_with_salary
from {{ ref('fct_vacancy') }}
group by 1, 2, 3, 4