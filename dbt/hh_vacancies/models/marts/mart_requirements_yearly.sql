{{ config(materialized='table') }}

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

terms as (
    select distinct v.vacancy_id, t.term
    from {{ ref('stg_vacancies') }} v
    cross join lateral regexp_split_to_table(v.terms_found, '[ ,;]+') as t(term)
    where v.terms_found is not null
      and t.term in (
          'team', 'тестирование', 'высшее_образование', 'техническое_образование',
          'английский_язык', 'agile', 'scrum', 'удалённая_работа', 'гибкий_график'
      )
)

select
    c.published_year,
    c.country_name,
    t.term,
    count(*) as vacancies,
    tot.vacancies_total,
    round(count(*)::numeric / tot.vacancies_total * 100, 2) as share_pct
from core c
join terms t on t.vacancy_id = c.vacancy_id
join totals tot on tot.published_year = c.published_year and tot.country_name = c.country_name
group by c.published_year, c.country_name, t.term, tot.vacancies_total