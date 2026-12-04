select
    case when country_name = 'Другие регионы' then area_name else country_name end as place,
    case when country_name = 'Другие регионы' then 'Другие регионы' else 'Малые страны СНГ' end as group_name,
    count(*) as vacancies,
    count(*) filter (where is_it_core) as vacancies_it_core,
    min(published_year) as first_year,
    max(published_year) as last_year,
    count(salary_rub) as vacancies_with_salary,
    count(*) filter (where salary_currency in ('USD', 'EUR')) as vacancies_usd_eur
from {{ ref('fct_vacancy') }}
where country_name in ('Другие регионы', 'Азербайджан', 'Грузия', 'Кыргызстан', 'Молдавия', 'Узбекистан')
group by 1, 2