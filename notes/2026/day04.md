## 📆 Day 4

**[❓ Problem](https://adventofcode.com/2026/day/4)**

**[1️⃣ Part 1 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day04_p1.sql)**

**[2️⃣ Part 2 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day04_p2.sql)**

## ⛏️ Techniques Used

`Mathematics` `Subqueries`

## 1️⃣ Part 1

The task is to find the length of the shortest string, which when repeated, has a substring equivalent to the input (excluding wildcards).
Since the wildcards can take any value in the alphabet, they can effectively be ignored in this problem.

In this part, the input strings are all 8 characters or less, with an alphabet of 6 characters. 
This led me to explore a few brute force solutions.
Enumerating all possible strings up to length 8 and checking the substring condition using `LIKE` was an option.
In addition, manually checking the conditions for a solution of length k to hold was possible.
However, both of these would be hard to debug or maintain.

Instead, I used a modular arithmetic approach. If two different letters have the same residue mod k, then k is not valid.
Using the `NOT EXISTS` + subquery pattern was effective to find any exceptions to the rule.
Summing over all rows gave the required answer.

## 2️⃣ Part 2

The task is the same, however, with the concatenation of all lines. 
Concatenating can be done by `GROUP_CONCAT`, ordering by the line number.
I used the approach from Part 1, but with a string of length >20000 and around 7000 non-wildcard letters.
An incorrect guess allowed me to reduce the search space to [1, 3000], which completed in around 15 minutes.