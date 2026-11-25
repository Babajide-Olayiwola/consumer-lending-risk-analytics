SELECT 
    dh.dpd_bucket,
    dh.observation_date,
    SUM(dh.outstanding_principal) AS total_outstanding_principal,
    SUM(dh.overdue_amount) AS total_overdue_amount
FROM credit.dpd_history dh
WHERE dh.dpd > 30 
  AND dh.observation_date = '2026-08-11'
GROUP BY dh.dpd_bucket, dh.observation_date
ORDER BY 
    CASE dh.dpd_bucket
        WHEN '31-60'   THEN 1
        WHEN '61-90'   THEN 2
        WHEN '91-180'  THEN 3
        WHEN '181+'    THEN 4
        ELSE 5
    END;
