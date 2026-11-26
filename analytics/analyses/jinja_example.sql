{% set roles = dbt_utils.get_column_values(table= ref('stg_job_postings') , column= 'search_term') -%}

{% for role in roles -%}
SELECT '{{ role }}' AS Search_term, COUNT(*) AS Total_count
FROM {{ref('stg_job_postings')}}
WHERE search_term = '{{ role }}'
{{ "UNION ALL" if not loop.last}}
{% endfor %}

