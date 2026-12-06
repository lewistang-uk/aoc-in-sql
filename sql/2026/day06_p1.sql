-- split string into source and comma sep nodes
WITH RECURSIVE find (id, source, ends) AS (
    SELECT
        id,
        substr(ln, 1, instr(ln, "-") - 1),
        substr(ln, instr(ln, "-") + 1)
    FROM day06
),

-- split comma sep nodes into individuals
split (id, val, rest) AS (
    SELECT
        id, 
        '',
        ends || ','
    FROM find

    UNION ALL

    SELECT
        id, 
        substr(rest, 1, instr(rest, ',') - 1),
        substr(rest, instr(rest, ',') + 1)
    FROM split
    WHERE rest != ''
),

-- find edges
edges (s, e) AS (
    SELECT 
        f.source,
        s.val
    FROM find f
    JOIN split s
    ON f.id = s.id
    WHERE s.val <> ''

    UNION ALL

    SELECT
        s.val,
        f.source
    FROM find f
    JOIN split s
    ON f.id = s.id
    WHERE s.val <> ''        
),

-- seen set here works too, but it's more memory efficient to just use SQLite union
bfs (s, node, count) AS (
    SELECT
        s, 
        s,
        0
    FROM edges
    GROUP BY s
    HAVING COUNT(*) = 2

    UNION

    SELECT
        b.s,
        e.e,
        b.count + 1
    FROM bfs b
    JOIN edges e
    ON b.node = e.s
    WHERE b.count < (SELECT CAST(SQRT(COUNT(DISTINCT s)) AS INTEGER) FROM edges)
)

SELECT 
    node
FROM bfs
WHERE count < (SELECT CAST(SQRT(COUNT(DISTINCT s)) AS INTEGER) FROM edges)
GROUP BY node
HAVING COUNT(DISTINCT s) = 4
;