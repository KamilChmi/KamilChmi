"""Execute the standalone read-only contract query on in-memory test metadata."""
from contextlib import closing
from pathlib import Path
import sqlite3
import unittest

QUERY = Path(__file__).with_name("procedure_contract.sql").read_text(encoding="utf-8")
SCHEMA = """
    ordinal INTEGER NOT NULL PRIMARY KEY CHECK (ordinal > 0),
    parameter_name TEXT NOT NULL COLLATE BINARY,
    parameter_mode TEXT NOT NULL CHECK (parameter_mode IN ('IN', 'OUT', 'INOUT')),
    type_signature TEXT NOT NULL COLLATE BINARY
"""

EXPECTED = [(1, "record_id", "IN", "int"),
            (2, "label", "IN", "nvarchar(64)"),
            (3, "new_version", "OUT", "decimal(9,2)")]


def compare_contract(expected, observed):
    with closing(sqlite3.connect(":memory:")) as connection:
        connection.execute(f"CREATE TABLE expected_parameter ({SCHEMA})")
        connection.execute(f"CREATE TABLE observed_parameter ({SCHEMA})")
        connection.executemany("INSERT INTO expected_parameter VALUES (?, ?, ?, ?)", expected)
        connection.executemany("INSERT INTO observed_parameter VALUES (?, ?, ?, ?)", observed)

        # The fixture contract forbids checking an absent or empty expected declaration.
        if not connection.execute("SELECT 1 FROM expected_parameter LIMIT 1").fetchone():
            raise ValueError("expected procedure declaration not loaded")
        return connection.execute(QUERY).fetchall()


class ContractFixture(unittest.TestCase):
    def test_equivalent_metadata(self):
        self.assertEqual(compare_contract(EXPECTED, list(reversed(EXPECTED))), [])

    def test_reports_missing_extra_and_mismatched_metadata(self):
        observed = [(1, "record_id", "IN", "int"),
                    (2, "caption", "IN", "nvarchar(128)"),
                    (4, "new_version", "IN", "decimal(9,2)")]
        self.assertEqual(compare_contract(EXPECTED, observed), [
            ("NAME_MISMATCH", 2), ("TYPE_MISMATCH", 2),
            ("MISSING_PARAMETER", 3), ("UNEXPECTED_PARAMETER", 4),
        ])

    def test_reports_direction_and_numeric_scale(self):
        observed = EXPECTED[:2] + [(3, "new_version", "IN", "decimal(9,4)")]
        self.assertEqual(compare_contract(EXPECTED, observed), [
            ("MODE_MISMATCH", 3), ("TYPE_MISMATCH", 3),
        ])

    def test_rejects_duplicate_ordinal(self):
        with self.assertRaises(sqlite3.IntegrityError):
            compare_contract(EXPECTED, EXPECTED + [EXPECTED[0]])

    def test_rejects_missing_expected_manifest(self):
        with self.assertRaises(ValueError):
            compare_contract([], [])


if __name__ == "__main__":
    unittest.main()
