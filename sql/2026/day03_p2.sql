-- find characters and their indices (i, j)
WITH RECURSIVE find(i, j, ch, ln) AS (
    SELECT 
        id, 
        1, 
        substr(ln, 1, 1),
        ln
    FROM day03

    UNION ALL

    SELECT 
        i,
        j+1,
        substr(ln, j+1, 1),
        ln
    FROM find
    WHERE j < length(ln)
),

-- filter characters for '#'
hash_positions AS (
    SELECT 
        i,
        j
    FROM find
    WHERE ch = '#'
),

find_squares AS (
    SELECT
        h1.i,
        h1.j,
        h2.i,
        h2.j
    FROM hash_positions h1
    JOIN hash_positions h2
    ON (h1.i, h1.j) < (h2.i, h2.j)
    AND (h1.i + h2.j - h1.j, h1.j - (h2.i - h1.i)) IN (SELECT * FROM hash_positions)
    AND (h2.i + h2.j - h1.j, h2.j - (h2.i - h1.i)) IN (SELECT * FROM hash_positions)
)

SELECT COUNT(*)/2
FROM find_squares
;