-- Rockies home games (Coors Field) against Rockies road games, season by season.
SELECT
  season,
  COUNTIF(home_team = 'COL') AS home_games,
  ROUND(AVG(IF(home_team = 'COL', visitor_runs + home_runs, NULL)), 2) AS coors_runs,
  ROUND(AVG(IF(visitor_team = 'COL', visitor_runs + home_runs, NULL)), 2) AS road_runs,
  ROUND(AVG(IF(home_team = 'COL', visitor_runs + home_runs, NULL))
      - AVG(IF(visitor_team = 'COL', visitor_runs + home_runs, NULL)), 2) AS runs_gap,
  ROUND(AVG(IF(home_team = 'COL', visitor_hr + home_hr, NULL)), 2) AS coors_hr,
  ROUND(AVG(IF(visitor_team = 'COL', visitor_hr + home_hr, NULL)), 2) AS road_hr,
  ROUND(AVG(IF(home_team = 'COL', visitor_hr + home_hr, NULL))
      - AVG(IF(visitor_team = 'COL', visitor_hr + home_hr, NULL)), 2) AS hr_gap
FROM `BASEBALL.games`
WHERE home_team = 'COL' OR visitor_team = 'COL'
GROUP BY season
ORDER BY season
