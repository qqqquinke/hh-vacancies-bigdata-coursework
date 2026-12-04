with core as (
    select vacancy_id, published_year, country_name
    from {{ ref('fct_vacancy') }}
    where is_it_core
),

totals as (
    select published_year, country_name, count(*) as vacancies_total
    from core
    group by 1, 2
),

tech as (
    select
        c.published_year,
        c.country_name,
        t.tech,
        t.category,
        count(distinct t.vacancy_id) as vacancies
    from {{ ref('stg_vacancy_tech') }} t
    join core c using (vacancy_id)
    group by 1, 2, 3, 4
)

select
    tech.published_year,
    tech.country_name,
    tech.tech,
    tech.category,
    tech.vacancies,
    totals.vacancies_total,
    round(tech.vacancies::numeric / totals.vacancies_total * 100, 2) as share_pct
from tech
join totals using (published_year, country_name)