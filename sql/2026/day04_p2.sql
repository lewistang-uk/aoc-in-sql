WITH RECURSIVE get_line (ln) AS (
    SELECT GROUP_CONCAT(ln, "" ORDER BY id)
    FROM day04
),

find (j, ch, ln) AS (
    SELECT 
        1, 
        substr(ln, 1, 1),
        ln
    FROM get_line

    UNION ALL

    SELECT 
        j+1,
        substr(ln, j+1, 1),
        ln
    FROM find
    WHERE j < length(ln)
),

letters AS (
    SELECT
        j,
        ch
    FROM find
    WHERE ch <> '?'
),

k_vals (k) AS (
    SELECT 1000
    
    UNION ALL

    SELECT k+1
    FROM k_vals
    WHERE k < 2000
) -- 1-1000 returned nothing, keep changing interval until a result

SELECT MIN(k) AS k
FROM k_vals
WHERE NOT EXISTS(
    SELECT 1 
    FROM (
        SELECT 
            letters.ch, 
            letters.j % k_vals.k AS grp
        FROM letters
    )
    GROUP BY grp
    HAVING MIN(ch) <> MAX(ch)
);