-- parse space separated string into individual entries
WITH RECURSIVE split(val, rest) AS (
    SELECT
        '',
        ln || ' '
    FROM day05
    UNION ALL
    SELECT
        substr(rest, 1, instr(rest, ' ') - 1),
        substr(rest, instr(rest, ' ') + 1)
    FROM split
    WHERE rest != ''
),

value_table AS (
    SELECT substr(val, 2, length(val)-2) AS val
    FROM split
    WHERE val != ''
),

edges (start_node, end_node) AS (
    SELECT 
        v1.val,
        v2.val
    FROM value_table v1
    CROSS JOIN value_table v2
),

find (val, curr) AS (
    SELECT
        "0",
        val
    FROM value_table
    WHERE length(val) = 1 or substr(val, 1, 1) = "0"

    UNION

    SELECT
        CASE 
            WHEN length(curr) = 1 AND val <> "0" THEN val || curr
            WHEN length(curr) = 1 AND val = "0" THEN curr
            WHEN substr(curr, 1, 1) = "*" 
                THEN CAST(CAST(val AS INTEGER) * CAST(substr(curr, 2, 1) AS INTEGER) AS TEXT)
            WHEN substr(curr, 1, 1) = "/" 
                THEN CAST(CAST(val AS INTEGER) / CAST(substr(curr, 2, 1) AS INTEGER) AS TEXT)
            WHEN substr(curr, 2, 1) = "-"
                THEN REPLACE(val, substr(curr, 1, 1), substr(curr, 4, 1))
            WHEN curr = "oct"
                THEN CAST(format('%o', CAST(val AS INTEGER)) AS TEXT)
            WHEN curr = "bksp" AND length(val) = 1 THEN "0"
            ELSE substr(val, 1, length(val)-1)
        END,
        end_node
    FROM find
    JOIN edges
    ON edges.start_node = find.curr
    WHERE length(val) <= 4
)

SELECT SUM(DISTINCT CAST(val AS INTEGER))
FROM find
WHERE length(val) <= 4
;