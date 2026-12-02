{{ config(materialized='table') }}
select
    area_name,
    min(country_name) as country_name
from {{ ref('hh_areas') }}
where depth > 0
group by area_name