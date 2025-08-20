-- Q1
SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM ipl_matches
        )
        WHERE winner IS NOT NULL
        GROUP BY winner
        ORDER BY wins DESC
        LIMIT 10;

-- Q2
SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') AS winner
            FROM test_matches
        )
        WHERE winner IS NOT NULL
        GROUP BY winner
        ORDER BY wins DESC
        LIMIT 10;

-- Q3
SELECT match_id, json_extract(outcome_json, '$.winner') AS winner
        FROM test_matches
        WHERE outcome_json IS NOT NULL
    )
    WHERE winner IS NOT NULL
    GROUP BY winner
    ORDER BY wins DESC LIMIT 10;

-- Q4
SELECT winner, COUNT(*) AS wins
    FROM (
        SELECT match_id, json_extract(outcome_json, '$.winner') AS winner
        FROM test_matches
        WHERE outcome_json IS NOT NULL
    )
    WHERE winner IS NOT NULL
    GROUP BY winner
    ORDER BY wins DESC LIMIT 10;

-- Q5
SELECT winner, COUNT(*) AS wins
        FROM (
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') AS winner
            FROM test_matches
        )
        WHERE winner IS NOT NULL
        GROUP BY winner
        ORDER BY wins DESC
        LIMIT 10;

-- Q6
SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM t20_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM ipl_matches
        )
        WHERE winner IS NOT NULL
        GROUP BY winner
        ORDER BY wins DESC
        LIMIT 10;

-- Q7
SELECT json_extract(outcome_json, '$.winner') AS winner FROM test_matches
        UNION ALL SELECT json_extract(outcome_json, '$.winner') FROM odi_matches
        UNION ALL SELECT json_extract(outcome_json, '$.winner') FROM t20_matches
        UNION ALL SELECT json_extract(outcome_json, '$.winner') FROM ipl_matches
    )
    WHERE winner IS NOT NULL
    GROUP BY winner ORDER BY wins DESC LIMIT 10;

-- Q8
SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM odi_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM t20_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM ipl_matches
        )
        WHERE winner IS NOT NULL
        GROUP BY winner
        ORDER BY wins DESC
        LIMIT 10;

-- Q9
SELECT winner, COUNT(*) AS wins
    FROM (
        SELECT json_extract(outcome_json, '$.winner') AS winner FROM test_matches
        UNION ALL SELECT json_extract(outcome_json, '$.winner') FROM odi_matches
        UNION ALL SELECT json_extract(outcome_json, '$.winner') FROM t20_matches
        UNION ALL SELECT json_extract(outcome_json, '$.winner') FROM ipl_matches
    )
    WHERE winner IS NOT NULL
    GROUP BY winner ORDER BY wins DESC LIMIT 10;

-- Q10
SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') AS winner FROM test_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM odi_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM t20_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM ipl_matches
        )
        WHERE winner IS NOT NULL
        GROUP BY winner
        ORDER BY wins DESC
        LIMIT 10;

-- Q11
SELECT winner, COUNT(*) AS wins
        FROM (
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') AS winner FROM test_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM odi_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM t20_matches
            UNION ALL
            SELECT DISTINCT match_id, json_extract(outcome_json, '$.winner') FROM ipl_matches
        )
        WHERE winner IS NOT NULL
        GROUP BY winner
        ORDER BY wins DESC
        LIMIT 10;

-- Q12
SELECT COUNT(*) AS centuries
    FROM innings WHERE runs >= 100;

-- Q13
SELECT COUNT(*) AS centuries
        FROM innings_scores
        WHERE runs >= 100;

-- Q14
SELECT batter, COUNT(*) AS centuries
    FROM innings WHERE runs >= 100
    GROUP BY batter ORDER BY centuries DESC LIMIT 10;

-- Q15
SELECT batting_team, COUNT(*) AS sixes
    FROM ipl_matches
    WHERE runs_batter=6
    GROUP BY batting_team
    ORDER BY sixes DESC LIMIT 5;

-- Q16
SELECT batter, SUM(runs_batter) AS total_runs
        FROM odi_matches
        GROUP BY batter
        ORDER BY total_runs DESC
        LIMIT 10;

-- Q17
SELECT batter, SUM(runs_batter) AS total_runs
        FROM ipl_matches
        GROUP BY batter
        ORDER BY total_runs DESC
        LIMIT 10;

-- Q18
SELECT batter, runs_batter FROM ipl_matches WHERE runs_batter = 6
        )
        GROUP BY batter
        ORDER BY sixes DESC
        LIMIT 10;

-- Q19
SELECT batter, COUNT(*) AS centuries
        FROM innings_runs
        WHERE runs >= 100
        GROUP BY batter
        ORDER BY centuries DESC
        LIMIT 10;

-- Q20
SELECT bowler, COUNT(*) AS wickets
        FROM t20_matches
        WHERE wicket_kind IS NOT NULL
        GROUP BY bowler
        ORDER BY wickets DESC
        LIMIT 10;

