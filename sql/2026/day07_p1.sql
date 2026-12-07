WITH RECURSIVE categorise (id, ln, cat) AS (
    SELECT
        id,
        ln,
        CASE
            WHEN instr(ln, ' is at ') <> 0 THEN 1
            WHEN instr(ln, ' from ') <> 0 THEN 2
            ELSE 3
        END
    FROM day07
),

cleaned (id, ln, cat) AS (
    SELECT
        id,
        TRIM(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            REPLACE(ln, 'and ', ''),
                            'between ', ''
                        ),
                        'from ', ''
                    ),
                    'is ', ''
                ),
                'at ', ''
            )
        ),
        cat
    FROM categorise
),

statements (id, cat, label, a, b) AS (
    SELECT
        id,
        cat,
        substr(ln, 1, instr(ln, ' ') - 1),
        substr(
            TRIM(substr(ln, instr(ln, ' ') + 1)),
            1,
            instr(TRIM(substr(ln, instr(ln, ' ') + 1)) || ' ', ' ') - 1
        ),
        TRIM(substr(
            TRIM(substr(ln, instr(ln, ' ') + 1)),
            instr(TRIM(substr(ln, instr(ln, ' ') + 1)) || ' ', ' ') + 1
        ))
    FROM cleaned
),

find (q, seen, k) AS (
    SELECT
        (SELECT GROUP_CONCAT(id, ',' ORDER BY cat, id) || ',' FROM statements),
        '',
        0

    UNION ALL

    SELECT
        CASE
            WHEN instr(f.seen, '(' || s.label || ' ') <> 0
                OR s.cat = 1
                OR (s.cat = 2 AND instr(f.seen, '(' || s.b || ' ') <> 0)
                OR (s.cat = 3
                    AND instr(f.seen, '(' || s.a || ' ') <> 0
                    AND instr(f.seen, '(' || s.b || ' ') <> 0)
            THEN substr(f.q, instr(f.q, ',') + 1) -- resolved
            ELSE substr(f.q, instr(f.q, ',') + 1)
                || substr(f.q, 1, instr(f.q, ',') - 1) || ',' -- not resolved, try again
        END,
        CASE
            WHEN instr(f.seen, '(' || s.label || ' ') <> 0 THEN f.seen -- if already in seen
            WHEN s.cat = 1 THEN f.seen || '(' || s.label || ' '
                || substr(s.a, 1, instr(s.a, ',') - 1) || ','
                || substr(s.a, instr(s.a, ',') + 1) || ')' -- add given coordinate to seen
            WHEN s.cat = 2 AND instr(f.seen, '(' || s.b || ' ') <> 0 THEN
                f.seen || '(' || s.label || ' '
                || (CAST(substr(
                    substr(f.seen, instr(f.seen, '(' || s.b || ' ')),
                    length(s.b) + 3,
                    instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ',')
                        - length(s.b) - 3
                ) AS INTEGER)
                + CAST(substr(s.a, 1, instr(s.a, ',') - 1) AS INTEGER)) || ','
                || (CAST(substr(
                    substr(f.seen, instr(f.seen, '(' || s.b || ' ')),
                    instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ',') + 1,
                    instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ')')
                        - instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ',') - 1
                ) AS INTEGER)
                + CAST(substr(s.a, instr(s.a, ',') + 1) AS INTEGER)) || ')' -- add (known coordinate + vector) to seen
            WHEN s.cat = 3
                AND instr(f.seen, '(' || s.a || ' ') <> 0
                AND instr(f.seen, '(' || s.b || ' ') <> 0 THEN
                f.seen || '(' || s.label || ' '
                || CAST((
                    CAST(substr(
                        substr(f.seen, instr(f.seen, '(' || s.a || ' ')),
                        length(s.a) + 3,
                        instr(substr(f.seen, instr(f.seen, '(' || s.a || ' ')), ',')
                            - length(s.a) - 3
                    ) AS INTEGER)
                    + CAST(substr(
                        substr(f.seen, instr(f.seen, '(' || s.b || ' ')),
                        length(s.b) + 3,
                        instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ',')
                            - length(s.b) - 3
                    ) AS INTEGER)
                ) / 2 AS INTEGER) || ','
                || CAST((
                    CAST(substr(
                        substr(f.seen, instr(f.seen, '(' || s.a || ' ')),
                        instr(substr(f.seen, instr(f.seen, '(' || s.a || ' ')), ',') + 1,
                        instr(substr(f.seen, instr(f.seen, '(' || s.a || ' ')), ')')
                            - instr(substr(f.seen, instr(f.seen, '(' || s.a || ' ')), ',') - 1
                    ) AS INTEGER)
                    + CAST(substr(
                        substr(f.seen, instr(f.seen, '(' || s.b || ' ')),
                        instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ',') + 1,
                        instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ')')
                            - instr(substr(f.seen, instr(f.seen, '(' || s.b || ' ')), ',') - 1
                    ) AS INTEGER)
                ) / 2 AS INTEGER) || ')' -- add the midpoint of known coordinates to seen
            ELSE f.seen -- leave unchanged
        END,
        f.k+1
    FROM find f
    JOIN statements s
        ON s.id = substr(f.q, 1, instr(f.q, ',') - 1)
    WHERE f.q <> ''
    LIMIT 100000
)

SELECT substr(
    seen,
    instr(seen, '(SHOVEL ') + 8,
    instr(substr(seen, instr(seen, '(SHOVEL ')), ')') - 9
)
FROM find
WHERE k = (SELECT MAX(k) FROM find)
;