import sqlite3
import argparse
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent
YEAR = 2025

parser = argparse.ArgumentParser(description="Load Advent of Code inputs and run SQLite solutions.")
parser.add_argument("--day", type=int, choices=range(1, 26), help="run solutions for one day")
parser.add_argument("--part", type=int, choices=(1, 2), help="run one part of the selected day")
args = parser.parse_args()

if args.part is not None and args.day is None:
    parser.error("--part requires --day")

# initialise db with inputs
conn = sqlite3.connect(ROOT / "aoc.db")
cursor = conn.cursor()

input_folder = ROOT / "inputs" / str(YEAR)
if not input_folder.is_dir():
    raise FileNotFoundError(
        f"No inputs folder found at {input_folder}. "
        f"Create it and add dayXX.txt files for {YEAR}."
    )

input_files = sorted(
    (file for file in input_folder.iterdir() if file.is_file()),
    key=lambda file: (
        int(match.group(1))
        if (match := re.fullmatch(r"day(\d{2})\.txt", file.name))
        else 100,
        file.name,
    ),
)

for file in input_files:
    match = re.fullmatch(r"(day\d{2})\.txt", file.name)
    if not match:
        continue

    table_name = match.group(1)
    if args.day is not None and int(table_name[3:]) != args.day:
        continue

    with file.open(encoding="utf-8") as f:
        cursor.execute(f"DROP TABLE IF EXISTS {table_name}")
        cursor.execute(
            f"""
            CREATE TABLE {table_name} (
                id INTEGER PRIMARY KEY,
                ln TEXT
            )
            """)
        cursor.executemany(
            f"INSERT INTO {table_name} (ln) VALUES (?)",
            ((line.rstrip("\n"),) for line in f)
        )

conn.commit()

# run sql queries
sql_folder = ROOT / "sql" / str(YEAR)
if not sql_folder.is_dir():
    raise FileNotFoundError(
        f"No SQL solution folder found at {sql_folder}. "
        f"Create it and add dayXX_pX.sql files for {YEAR}."
    )

sql_files = sorted(
    (file for file in sql_folder.iterdir() if file.is_file()),
    key=lambda file: file.name,
)

for file in sql_files:
    match = re.fullmatch(r"(day\d{2})_p([12])\.sql", file.name)
    if not match:
        continue

    day_name, part = match.groups()
    if args.day is not None and int(day_name[3:]) != args.day:
        continue
    if args.part is not None and int(part) != args.part:
        continue
    if file.name in ["day07_p2.sql", "day11_p2.sql"]:
        print(f"Solution to {file.stem}: Not shown due to timeout")
        continue
    with file.open(encoding="utf-8") as f:
        query = f.read()

    rows = cursor.execute(query).fetchall()

    for row in rows:
        print(f"Solution to {file.stem}: {row}")

conn.close()
