{{ config(materialized='table') }}

select
    published_year,
    case when country_name = 'Другие регионы' then area_name else country_name end as place,
    case when country_name = 'Другие регионы' then 'Другие регионы' else 'Малые страны СНГ' end as group_name,
    count(*) as vacancies,
    count(*) filter (where is_it_core) as vacancies_it_core,
    count(salary_rub) filter (where is_it_core) as vacancies_with_salary,
    count(*) filter (
        where is_it_core and salary_currency in ('USD', 'EUR') and salary_rub is not null
    ) as vacancies_usd_eur
from {{ ref('fct_vacancy') }}
where country_name in ('Другие регионы', 'Азербайджан', 'Грузия', 'Кыргызстан', 'Молдавия', 'Узбекистан')
group by 1, 2, 3