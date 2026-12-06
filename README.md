# aoc-in-sql

Solutions to Advent of Code puzzles using SQLite. The collection contains solutions to the 2025 and 2026 problems.

---

## Techniques

`Recursive CTEs` `Subqueries` `Window Functions` `Mathematics` `String Manipulation` `Complex Joins` `Query Optimisation` `Gaps and Islands` `Aggregation`

---

## Structure 

```bash
aoc-in-sql/
├── .gitignore
├── .gitattributes
├── README.md
├── run.py                 # runner to execute SQL solutions
├── inputs/
│   ├── 2025/              # personal 2025 puzzle inputs (not tracked)
│   └── 2026/              # personal 2026 puzzle inputs (not tracked)
├── inputs.example/        # example input folder
├── notes/
│   └── 2025/              # notes for 2025 solutions
└── sql/
    ├── 2025/              # SQL solutions for 2025
    └── 2026/              # SQL solutions for 2026
```

Inputs can be obtained from https://adventofcode.com after creating an account. Save personal inputs by year as `inputs/2025/dayXX.txt` or `inputs/2026/dayXX.txt`, for example `inputs/2026/day01.txt`. A public example is available in `inputs.example/day01.txt`.

---

## Instructions

Clone the repository, add input files, and run the `run.py` script. Python version used is 3.14.2.

```bash
git clone https://github.com/lewistang-uk/aoc-in-sql.git
cd aoc-in-sql
# add input text documents as inputs/2025/dayXX.txt
python run.py
```

To run only selected solutions:

```bash
python run.py --day 1
python run.py --day 1 --part 2
```

---

## Challenges

Each puzzle input is read from a text file by the run.py script and saved line-by-line into a table. 
The query is then read and executed, with the output printed to stdout.
No Python helper functions were used other than the above.
GitHub Copilot is used only to maintain the repository; all solutions are my work.

Each solution runs in a single SQL query using SQLite version 3.50.4. 
No CREATE, DELETE or INSERT statements were used.

Note that SQLite does not have a splitting function or regular expressions by default, so other string methods were used.

Recursive CTEs are the only way to implement recursion or iteration. 
However, these are very restrictive - aggregation is not permitted, and other CTEs cannot be defined within a recursive CTE.
This forces creative use of strings for implicit data structures, for example, 
a queue in [Day 4 Part 2](./sql/2025/day04_p2.sql) and a union-find in [Day 8 Part 2](./sql/2025/day08_p2.sql).

---

## Solutions (2026)

Key:

- ✅ - solved
- ☑️ - solved but rework needed
- 🟠 - unsolved

| Day | Part 1 | Part 2 | Notes | Main Techniques |
|:---:|:------:|:------:|:-----:|:----------:|
| 01 | ✅ | ✅ | [Notes](./notes/2026/day01.md) | `Aggregation` `Mathematics` |
| 02 | ✅ | ✅ | [Notes](./notes/2026/day02.md) | `Recursive CTEs` `Mathematics` `Window Functions` |
| 03 | ✅ | ✅ | [Notes](./notes/2026/day03.md) | `Recursive CTEs` `Complex Joins` `Mathematics` |
| 04 | ✅ | ☑️ | [Notes](./notes/2026/day04.md) | `Subqueries` `Mathematics` |
| 05 | ✅ | ✅ | [Notes](./notes/2026/day05.md) | `Recursive CTEs` `Complex Joins` |

---

## Solutions (2025)

| Day | Part 1 | Part 2 | Notes | Main Techniques |
|:---:|:------:|:------:|:-----:|:----------:|
| 01 | ✅ | ✅ | [Notes](./notes/2025/day01.md) | `Window Functions` `Mathematics` `Aggregation` |
| 02 | ✅ | ✅ | [Notes](./notes/2025/day02.md) | `Mathematics` `Recursive CTEs` |
| 03 | ✅ | ✅ | [Notes](./notes/2025/day03.md) | `String Manipulation` `Recursive CTEs` |
| 04 | ✅ | ✅ | [Notes](./notes/2025/day04.md) | `Recursive CTEs` `String Manipulation` |
| 05 | ✅ | ✅ | [Notes](./notes/2025/day05.md) | `Joins` `Window Functions` `Subqueries` |
| 06 | ✅ | ✅ | [Notes](./notes/2025/day06.md) | `Gaps and Islands` `Recursive CTEs` `Mathematics` |
| 07 | ✅ | ✅ | [Notes](./notes/2025/day07.md) | `Recursive CTEs` `Subqueries` | 
| 08 | ✅ | ✅ | [Notes](./notes/2025/day08.md) | `String Manipulation` `Recursive CTEs` `Joins` |
| 09 | ✅ | ✅ | [Notes](./notes/2025/day09.md) | `Query Optimisation` `Subqueries` `Joins` |
| 10 | ✅ | 🟠 | [Notes](./notes/2025/day10.md) | `Recursive CTEs` `String Manipulation` `Mathematics` |
| 11 | ✅ | ☑️ | [Notes](./notes/2025/day11.md) | `Recursive CTEs` `Query Optimisation` |
| 12 | ✅ | ✅\* | [Notes](./notes/2025/day12.md) | `String Manipulation` `Gaps and Islands` `Recursive CTEs` |

\* The final day of Advent of Code does not have a part 2.

---

## Table Schema

| Column | Type | Description |
|:------:|:----:|:-----------:|
| id (PK) | INTEGER | The line numbers of the input, 1-indexed |
| ln | TEXT | The lines of the puzzle input |
