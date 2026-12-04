-- find characters and their indices (i, j)
WITH RECURSIVE find (i, j, ch, ln) AS (
    SELECT 
        id, 
        1, 
        substr(ln, 1, 1),
        ln
    FROM day04

    UNION ALL

    SELECT 
        i,
        j+1,
        substr(ln, j+1, 1),
        ln
    FROM find
    WHERE j < length(ln)
),

letters AS (
    SELECT 
        i,
        j,
        ch
    FROM find
    WHERE ch <> '?'
),

iterate (k, i, valid) AS (
    SELECT
        1,
        id,
        0
    FROM day04

    UNION ALL
    
    SELECT
        k+1,
        i,
        CASE WHEN NOT EXISTS(
            SELECT 1 
            FROM letters l1 
            JOIN letters l2 
            ON l1.j <> l2.j
            AND l1.ch <> l2.ch
            AND l1.j % k = l2.j % k
            WHERE l1.i = iterate.i
            AND l2.i = iterate.i
        ) THEN 1
        ELSE 0 END
    FROM iterate
    WHERE k < 9
),

min_len AS (
    SELECT 
        MIN(k) - 1 AS mn
    FROM iterate
    WHERE valid = 1
    GROUP BY i
)

SELECT SUM(mn)
FROM min_len
;