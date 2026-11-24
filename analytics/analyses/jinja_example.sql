{% set roles = ['data analyst', 'data engineer', 'data scientist'] -%}

{% for role in roles -%}
SELECT '{{role | title }}' AS Search_term, COUNT(*) AS Total_count
FROM {{ref('stg_job_postings')}}
WHERE search_term = '{{role | title }}'
{{ "UNION ALL" if not loop.last}}
{%- endfor %}

