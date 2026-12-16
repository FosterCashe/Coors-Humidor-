-- The four cells of the difference in differences: Coors and road, before and after 2002.
SELECT
  IF(season < 2002, 'before', 'after')    AS period,
  IF(home_team = 'COL', 'coors', 'road')  AS site,
  COUNT(*)                                AS games,
  ROUND(AVG(visitor_runs + home_runs), 2)    AS runs_per_game,
  ROUND(STDDEV(visitor_runs + home_runs), 2) AS runs_sd,
  ROUND(AVG(visitor_hr + home_hr), 2)        AS hr_per_game,
  ROUND(STDDEV(visitor_hr + home_hr), 2)     AS hr_sd
FROM `BASEBALL.games`
WHERE home_team = 'COL' OR visitor_team = 'COL'
GROUP BY period, site
ORDER BY period DESC, site
