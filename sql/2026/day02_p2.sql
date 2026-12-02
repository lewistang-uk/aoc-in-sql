WITH RECURSIVE split (ln, letter, i) AS (
    SELECT
        ln,
        "r",
        1
    FROM day02

    UNION ALL
    
    SELECT
        ln,
        substr(ln, i, 1),
        i + 1
    FROM split
    WHERE i <= (
        SELECT LENGTH(ln)
        FROM day02
    )
),

counts AS (
    SELECT
        letter, 
        instr("rvbgyo", letter) AS i,
        COUNT(*) AS ct
    FROM split
    WHERE letter <> ""
    GROUP BY letter
),

lagged AS (
    SELECT 
        letter, 
        ct, 
        LAG(letter) OVER (ORDER BY i) AS lag_letter
    FROM counts
),

greedy AS (
    SELECT
        CASE 
            WHEN lag_letter IS NULL THEN (ct-1)*6
            ELSE (ct-1) * 6 + ((instr("roygbv", letter) - instr("roygbv", lag_letter) + 6) % 6)
        END AS ct
    FROM lagged
)

SELECT SUM(ct) 
FROM greedy
;