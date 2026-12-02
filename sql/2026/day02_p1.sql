WITH RECURSIVE find (ln, curr, i, ct) AS (
    SELECT
        ln,
        "r",
        1,
        0
    FROM day02

    UNION ALL

    SELECT 
        ln,
        substr(ln, i, 1),
        i+1,
        CASE 
            WHEN curr = substr(ln, i, 1) 
            THEN count + 6 
            ELSE count + ((instr("roygbv", substr(ln, i, 1)) - instr("roygbv", curr) + 6) % 6)
        END
    FROM find
    WHERE i <= LENGTH(ln)
)

SELECT MAX(ct)
FROM find
;