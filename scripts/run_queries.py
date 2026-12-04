"""Run the repository's SQL validation queries against the sample SQLite DB."""

from __future__ import annotations

import argparse
import sqlite3
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_DB = ROOT / "database" / "employee_management.db"
QUERY_FILE = ROOT / "queries" / "SQL_Test_Queries.sql"


def load_statements(path: Path) -> list[tuple[str, str]]:
    statements: list[tuple[str, str]] = []
    current: list[str] = []
    test_id = "SQL"

    for line in path.read_text(encoding="utf-8").splitlines():
        stripped = line.strip()
        if not stripped:
            continue
        if stripped.startswith("--"):
            if stripped.startswith("-- SQL-"):
                test_id = stripped.split(":", 1)[0].replace("-- ", "")
            continue

        current.append(line)
        if ";" in line:
            sql = "\n".join(current).strip()
            if sql:
                statements.append((test_id, sql))
            current = []

    if current:
        raise ValueError("The SQL file ends with an incomplete statement.")
    return statements


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--database", type=Path, default=DEFAULT_DB)
    parser.add_argument("--show-rows", action="store_true", help="Print returned rows for each query.")
    args = parser.parse_args()

    if not args.database.is_file():
        parser.error(f"Database file not found: {args.database}")
    statements = load_statements(QUERY_FILE)
    if not statements:
        parser.error(f"No SQL statements found in {QUERY_FILE}")

    failures = 0
    with sqlite3.connect(args.database) as connection:
        connection.row_factory = sqlite3.Row
        for test_id, sql in statements:
            try:
                cursor = connection.execute(sql)
                rows = cursor.fetchall() if cursor.description else []
                print(f"{test_id}: executed successfully; {len(rows)} row(s) returned")
                if args.show_rows:
                    for row in rows:
                        print("  ", dict(row))
            except sqlite3.Error as error:
                failures += 1
                print(f"{test_id}: ERROR - {error}")

    print(f"\nQueries: {len(statements)} | Execution errors: {failures}")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
