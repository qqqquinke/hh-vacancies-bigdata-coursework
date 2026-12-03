{{ config(materialized='table') }}
with t as (
    select
        vacancy_id,
        coalesce(string_to_array(prof_classes_found, ' '), '{}') as classes
    from {{ ref('stg_vacancies') }}
)
select
    vacancy_id,
    classes && array['programmer','tester','analyst','sysadmin','devops','data_scientist',
                     'architector','it_security','teamlead','sap','web_master','verst',
                     'machine_learner'] as is_it_core,
    classes && array['programmer','tester','analyst','sysadmin','devops','data_scientist',
                     'architector','it_security','teamlead','sap','web_master','verst',
                     'machine_learner',
                     'support','consultant','proj_manager','designer','engineer'] as is_it_extended
from t