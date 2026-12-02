{{ config(materialized='table') }}
select
    nullif(id, '')::bigint                           as vacancy_id,
    name                                             as vacancy_name,
    left(published_at, 4)::int                       as published_year,
    nullif(published_at, '')::timestamptz            as published_at,
    nullif(salary_from, '')::numeric                 as salary_from,
    nullif(salary_to, '')::numeric                   as salary_to,
    nullif(lower(salary_gross), '')::boolean         as salary_gross,
    nullif(salary_currency, '')                      as salary_currency,
    area_name, schedule_name, experience_name, employment_name,
    employer_id, employer_name, key_skills, prof_classes_found, terms_found
from {{ source('raw', 'vacancies') }}