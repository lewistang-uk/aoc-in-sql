## 📆 Day 1

**[❓ Problem](https://adventofcode.com/2026/day/1)**

**[1️⃣ Part 1 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day01_p1.sql)**

**[2️⃣ Part 2 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day01_p2.sql)**

## ⛏️ Techniques Used

`Mathematics` `Aggregation`

## 1️⃣ Part 1

The task is to return the product of the three most common numbers in the input.
Unusually, this problem translates well to SQL.
After aggregating the numbers by count, the table can be filtered for only the three most frequent ones.
Using the product shortcut seen in [last year's Day 6](../../sql/2025/day06_p1.sql) gives the required answer.

## 2️⃣ Part 2

The task is to return the product of the three least common numbers. 
The solution from Part 1 can be reused, this time sorting in reverse.