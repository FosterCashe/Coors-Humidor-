-- Load check and league trend.
-- Scoring across baseball moved during these years, which is why a plain
-- before and after at Coors Field is not enough.
SELECT
  season,
  COUNT(*) AS games,
  ROUND(AVG(visitor_runs + home_runs), 2) AS runs_per_game
FROM `BASEBALL.games`
GROUP BY season
ORDER BY season
