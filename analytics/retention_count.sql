DROP TABLE IF EXISTS retention_counts;

CREATE TABLE retention_counts AS
SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT CustomerID) AS customers
FROM customer_cohorts
GROUP BY cohort_month, cohort_index
ORDER BY cohort_month, cohort_index;
--Customer counts matching new customers in that month
SELECT *
FROM retention_counts
WHERE cohort_index = 0;
--cohort_index starting at 0 , increasing gradually
SELECT *
FROM retention_counts
ORDER BY cohort_month, cohort_index
LIMIT 15;
