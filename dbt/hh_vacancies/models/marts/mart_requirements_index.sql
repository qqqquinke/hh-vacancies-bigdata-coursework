{{ config(materialized='table') }}

with base as (
    select
        r.published_year,
        r.country_name,
        r.term,
        r.share_pct,
        d.avg_terms_per_vacancy,
        r.share_pct / d.avg_terms_per_vacancy as share_per_term
    from {{ ref('mart_requirements_yearly') }} r
    join {{ ref('mart_terms_density') }} d
      on d.published_year = r.published_year and d.country_name = r.country_name
)

select
    published_year,
    country_name,
    term,
    share_pct,
    avg_terms_per_vacancy,
    round((100 * share_per_term / first_value(share_per_term) over (
        partition by country_name, term order by published_year
    ))::numeric, 1) as index_base_100
from base

