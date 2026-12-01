WITH counts AS (
    SELECT
        ln,
        COUNT(*) AS ct
    FROM day01
    GROUP BY ln
    ORDER BY ct DESC
    LIMIT 3
)

SELECT ROUND(EXP(SUM(LN(CAST(ln AS INT)))))
FROM counts
;