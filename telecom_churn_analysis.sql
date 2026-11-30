use telecom_churn;

select count(*) from churn_raw;

describe churn_raw;

SELECT
  SUM(calls_made < 0) AS neg_calls,
  SUM(sms_sent < 0) AS neg_sms,
  SUM(data_used < 0) AS neg_data
FROM churn_raw;

CREATE TABLE churn_clean AS
SELECT
  customer_id, telecom_partner, gender, age, state, city,
  date_of_registration, num_dependents, estimated_salary,
  CASE WHEN calls_made < 0 THEN NULL ELSE calls_made END AS calls_made,
  CASE WHEN sms_sent < 0 THEN NULL ELSE sms_sent END AS sms_sent,
  CASE WHEN data_used < 0 THEN NULL ELSE data_used END AS data_used,
  churn,
  DATEDIFF('2023-05-04', date_of_registration) AS tenure_days,
  CASE WHEN age < 30 THEN '18-29'
       WHEN age < 45 THEN '30-44'
       WHEN age < 60 THEN '45-59'
       ELSE '60+' END AS age_group,
  CASE WHEN estimated_salary < 50000 THEN 'Low'
       WHEN estimated_salary < 100000 THEN 'Medium'
       ELSE 'High' END AS salary_band
FROM churn_raw;

SELECT COUNT(*), SUM(calls_made IS NULL) AS null_calls FROM churn_clean;

select count(*) as customers, round(avg(churn)*100, 2) as churn_pct
from churn_clean;

SELECT age_group, COUNT(*) AS customers,
       ROUND(AVG(churn)*100, 2) AS churn_pct
FROM churn_clean
GROUP BY age_group
ORDER BY churn_pct DESC;

SELECT salary_band, COUNT(*) AS customers,
       ROUND(AVG(churn)*100, 2) AS churn_pct
FROM churn_clean
GROUP BY salary_band
ORDER BY churn_pct DESC;

SELECT churn,
       ROUND(AVG(calls_made), 1) AS avg_calls,
       ROUND(AVG(sms_sent), 1) AS avg_sms,
       ROUND(AVG(data_used), 0) AS avg_data,
       ROUND(AVG(tenure_days), 0) AS avg_tenure_days
FROM churn_clean
GROUP BY churn;

SELECT 'partner' AS factor, telecom_partner AS grp,
       COUNT(*) AS customers, ROUND(AVG(churn)*100,2) AS churn_pct
FROM churn_clean GROUP BY telecom_partner
UNION ALL
SELECT 'dependents', CAST(num_dependents AS CHAR),
       COUNT(*), ROUND(AVG(churn)*100,2)
FROM churn_clean GROUP BY CAST(num_dependents AS CHAR)
UNION ALL
SELECT 'city', city,
       COUNT(*), ROUND(AVG(churn)*100,2)
FROM churn_clean GROUP BY city
UNION ALL
SELECT 'reg_year', CAST(YEAR(date_of_registration) AS CHAR),
       COUNT(*), ROUND(AVG(churn)*100,2)
FROM churn_clean GROUP BY CAST(YEAR(date_of_registration) AS CHAR);

SELECT state, COUNT(*) AS customers,
       ROUND(AVG(churn)*100, 2) AS churn_pct,
       RANK() OVER (ORDER BY AVG(churn) DESC) AS churn_rank
FROM churn_clean
GROUP BY state;