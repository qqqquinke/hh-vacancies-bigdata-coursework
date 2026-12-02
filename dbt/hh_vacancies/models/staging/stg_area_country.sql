{{ config(materialized='table') }}
with all_areas as (
    select distinct area_name from {{ ref('stg_vacancies') }}
),
joined as (
    select
        v.area_name,
        coalesce(o.country_name, a.country_name) as country_from_ref
    from all_areas v
    left join {{ ref('area_overrides') }} o using (area_name)
    left join {{ ref('stg_areas') }} a using (area_name)
)
select
    area_name,
    case
        when country_from_ref is not null then country_from_ref
        when area_name ~ '\((ВКО|ЮКО|СКО|ЗКО)\)' or area_name ~ '(Павлодар|Кызылорд|Акмол|Мангистау|Актюб|Алматин)' then 'Казахстан'
        when area_name ~ 'Украина|Донецк|Луганск' then 'Украина'
        else 'Россия'
    end as country_name,
    (country_from_ref is null) as is_inferred
from joined