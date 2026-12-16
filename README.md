# Did the humidor fix Coors Field?

In 2002 the Colorado Rockies began storing game balls in a humidor. This project measures what happened to scoring at Coors Field afterward, using difference in differences in plain SQL.

Write-up with charts: https://fostercashe.github.io/humidor.html

## Result

| Runs per game | Coors Field | Rockies road games | Gap |
|---|---|---|---|
| 1995 to 2001 | 13.83 | 8.81 | 5.02 |
| 2002 to 2010 | 11.17 | 8.83 | 2.34 |
| Change | -2.66 | +0.02 | **-2.68** |

- Scoring at Coors Field fell by 2.68 runs a game relative to the same team's road games. Plausible range: 1.9 to 3.4.
- Home runs fell by 0.75 a game. Plausible range: 0.5 to 1.0.
- Running the same comparison on the other 29 teams gives changes between -0.81 and +1.18. Colorado stands alone.

## What it cannot say

The gap dropped by about 2 runs right away, then kept sliding for four more years. A one-time change to the baseballs does not obviously explain the second part. Other things changed at Coors Field in the same period, and this method cannot separate them. The humidor is the leading explanation, not a proven sole cause.

The range treats each game as independent, which is a simplification.

## Queries

| File | What it does |
|---|---|
| `01_league_scoring.sql` | Load check and league scoring by season |
| `02_coors_by_season.sql` | Coors Field against road games, season by season |
| `03_four_cells.sql` | The four cells: Coors and road, before and after |
| `04_estimate.sql` | The estimate and its range in one row |
| `05_placebo.sql` | The same comparison for every team |

## Run it

1. Create a BigQuery dataset named `BASEBALL`.
2. Load `data/mlb_games_1995_2010.csv` as a table named `games`, with schema auto-detect on.
3. Run the queries in order.

## Data

`data/mlb_games_1995_2010.csv` has one row per game: 38,131 regular season games from 1995 to 2010, built from Retrosheet game logs.

Columns: `season`, `game_date`, `visitor_team`, `home_team`, `visitor_runs`, `home_runs`, `visitor_hr`, `home_hr`, `park_id`.

The information used here was obtained free of charge from and is copyrighted by Retrosheet. Interested parties may contact Retrosheet at www.retrosheet.org.
