{{ config(materialized='table') }}
select
    published_year,
    country_name,
    case
        when salary_currency in ('USD','EUR') then 'USD/EUR'
        when (country_name = 'Россия'    and salary_currency = 'RUR')
          or (country_name = 'Беларусь'  and salary_currency = 'BYR')
          or (country_name = 'Украина'   and salary_currency = 'UAH')
          or (country_name = 'Казахстан' and salary_currency = 'KZT') then 'местная'
        else 'другая'
    end as currency_group,
    count(salary_rub) as vacancies_with_salary,
    percentile_cont(0.5) within group (order by salary_rub) as median_salary_rub
from {{ ref('fct_vacancy') }}
where is_it_core
  and salary_rub is not null
  and country_name in ('Россия','Украина','Беларусь','Казахстан')
group by 1, 2, 3