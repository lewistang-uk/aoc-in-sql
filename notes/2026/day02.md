## 📆 Day 2

**[❓ Problem](https://adventofcode.com/2026/day/2)**

**[1️⃣ Part 1 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day02_p1.sql)**

**[2️⃣ Part 2 Solution](https://github.com/lewistang-uk/aoc-in-sql/blob/main/sql/2026/day02_p2.sql)**

## ⛏️ Techniques Used

`Mathematics` `Recursive CTEs`

## 1️⃣ Part 1

The task is to find the distance a robot travels given a string of letters, 
where the robot has to travel to the next letter given in the string on an infinitely recurring string.
Using a recursive CTE, we can iterate through the letters and add a score based on modular arithmetic.
The final distance travelled is the solution.

## 2️⃣ Part 2

The task is to reorder the letters so that the robot travels the furthest.
We notice that the longest step after a letter is itself. 
The score of putting a letter after another occurrence of itself maximises the distance.
This leads to a greedy solution, where we count the frequency and order the letters to maximise the distance travelled.
Using frequency counts allows us to skip enumeration and directly calculate the distance.