-- The estimate and its range in one row.
-- estimate = (Coors after - road after) - (Coors before - road before)
-- standard error = sqrt of the sum of variance / games across the four cells
WITH cells AS (
  SELECT
    season >= 2002     AS is_after,
    home_team = 'COL'  AS is_coors,
    COUNT(*) AS n,
    AVG(visitor_runs + home_runs) AS runs,  VARIANCE(visitor_runs + home_runs) AS runs_var,
    AVG(visitor_hr + home_hr)     AS hr,    VARIANCE(visitor_hr + home_hr)     AS hr_var
  FROM `BASEBALL.games`
  WHERE home_team = 'COL' OR visitor_team = 'COL'
  GROUP BY is_after, is_coors
),
est AS (
  SELECT
    SUM(IF(is_after = is_coors, 1, -1) * runs) AS runs_did,
    SQRT(SUM(runs_var / n))                    AS runs_se,
    SUM(IF(is_after = is_coors, 1, -1) * hr)   AS hr_did,
    SQRT(SUM(hr_var / n))                      AS hr_se
  FROM cells
)
SELECT
  ROUND(runs_did, 2) AS runs_estimate,
  ROUND(runs_did - 1.96 * runs_se, 2) AS runs_low,
  ROUND(runs_did + 1.96 * runs_se, 2) AS runs_high,
  ROUND(hr_did, 2) AS hr_estimate,
  ROUND(hr_did - 1.96 * hr_se, 2) AS hr_low,
  ROUND(hr_did + 1.96 * hr_se, 2) AS hr_high
FROM est
