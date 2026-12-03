{{ config(materialized='table') }}
select
    v.vacancy_id,
    v.published_year,
    v.published_at,
    v.area_name,
    c.country_name,
    v.schedule_name,
    v.experience_name,
    v.employment_name,
    f.is_it_core,
    f.is_it_extended,
    s.salary_currency,
    s.salary_gross,
    s.salary_rub
from {{ ref('stg_vacancies') }} v
join {{ ref('stg_vacancy_flag') }} f using (vacancy_id)
join {{ ref('stg_area_country') }} c using (area_name)
left join {{ ref('stg_vacancy_salary') }} s using (vacancy_id)