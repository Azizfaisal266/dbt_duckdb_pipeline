WITH total AS (
SELECT month , SUM(postings) as total_postings 
FROM {{ref ('jobs_per_month')}}
GROUP BY month 
) , remote AS (

SELECT DATE_TRUNC('month',search_date) AS month , COUNT(*) AS remote_postings 
FROM {{ ref ('job_postings') }}
WHERE job_work_from_home
GROUP BY month 
) 
SELECT month , total_postings, remote_postings , 
ROUND(100.0*remote_postings/total_postings,1) as Prc_remote 
FROM total
JOIN remote Using (month)
ORDER BY month 


