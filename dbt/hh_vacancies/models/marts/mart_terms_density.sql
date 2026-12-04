{{ config(materialized='table') }}

select
    f.published_year,
    f.country_name,
    count(*) as vacancies,
    round(avg(coalesce(
        cardinality(regexp_split_to_array(nullif(trim(v.terms_found), ''), '[ ,;]+')), 0
    ))::numeric, 2) as avg_terms_per_vacancy
from {{ ref('fct_vacancy') }} f
join {{ ref('stg_vacancies') }} v using (vacancy_id)
where f.is_it_core
group by 1, 2