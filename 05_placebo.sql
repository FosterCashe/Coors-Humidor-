-- Placebo test: run the same comparison for every team, as if each one
-- had installed a humidor in 2002. Teams without games in both periods drop out.
WITH team_games AS (
  SELECT home_team AS team, 'home' AS site, season, visitor_runs + home_runs AS runs FROM `BASEBALL.games`
  UNION ALL
  SELECT visitor_team AS team, 'road' AS site, season, visitor_runs + home_runs AS runs FROM `BASEBALL.games`
),
gaps AS (
  SELECT
    team,
    AVG(IF(season <  2002 AND site = 'home', runs, NULL)) - AVG(IF(season <  2002 AND site = 'road', runs, NULL)) AS gap_before,
    AVG(IF(season >= 2002 AND site = 'home', runs, NULL)) - AVG(IF(season >= 2002 AND site = 'road', runs, NULL)) AS gap_after
  FROM team_games
  GROUP BY team
)
SELECT team, ROUND(gap_before, 2) AS gap_before, ROUND(gap_after, 2) AS gap_after,
       ROUND(gap_after - gap_before, 2) AS change
FROM gaps
WHERE gap_before IS NOT NULL AND gap_after IS NOT NULL
ORDER BY change
