SELECT 
DATE_TRUNC('month',search_date) as month,
search_term AS role , 
COUNT(*) as postings
FROM {{ ref ('job_postings') }}
GROUP BY month,role
Order by month , role 