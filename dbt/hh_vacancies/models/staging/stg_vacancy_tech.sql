{{ config(materialized='table') }}
select distinct
    v.vacancy_id,
    d.tech,
    d.category
from {{ ref('stg_vacancies') }} v
join {{ ref('stg_vacancy_flag') }} f using (vacancy_id)
cross join lateral unnest(string_to_array(v.terms_found, ' ')) as tok
join {{ ref('tech_dictionary') }} d on d.term = tok
where f.is_it_core