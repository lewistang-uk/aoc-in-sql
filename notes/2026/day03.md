## 📆 Day 3

**[❓ Problem](https://adventofcode.com/2026/day/3)**

**[1️⃣ Part 1 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day03_p1.sql)**

**[2️⃣ Part 2 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day03_p2.sql)**

## ⛏️ Techniques Used

`Mathematics` `Subqueries`

## 1️⃣ Part 1

The task is to find the number of squares in a grid, given locations of possible vertices.
After parsing the input into a list of vertices, we can join the vertices which would form the negative diagonal of a square.
These uniquely identify a square, so no adjustment for overcounting is required.
Checking the last two coordinates to ensure the square is valid and counting the array gives the required result.

## 2️⃣ Part 2

The task is to find the number of squares in the grid, now including all rotations.
I tried a similar approach: pair all vertices to form diagonals, calculate the necessary other vertices and check their existence.
However, this leads to floating point errors from square root operations, so the approach is not reliable.

Instead, I paired all vertices to form a single side of a square, then checking the vertices using the induced side vector.
Using a canonical ordering and only checking one direction of rotations leads to overcounting by a factor of two.
Thus dividing by two leads to the correct solution.

Note that even though an O(1) set lookup is not possible in SQLite, we can take advantage of Bloom filters. 
It can deduce whether a vertex is definitely not in the table, or whether it might be.
It cannot make false negative decisions, which leads to improved efficiency when checking many vertices.