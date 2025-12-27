DROP TABLE IF EXISTS retention_percentages;

CREATE TABLE retention_percentages AS
SELECT
    rc.cohort_month,
    rc.cohort_index,
    rc.customers,

    ROUND(
        rc.customers * 100.0 / rc0.customers,
        2
    ) AS retention_pct

FROM retention_counts rc
JOIN retention_counts rc0
    ON rc.cohort_month = rc0.cohort_month
   AND rc0.cohort_index = 0

ORDER BY rc.cohort_month, rc.cohort_index;

SELECT *
FROM retention_percentages
WHERE cohort_index = 0;

SELECT *
FROM retention_percentages
WHERE cohort_month = '2010-12'
ORDER BY cohort_index;