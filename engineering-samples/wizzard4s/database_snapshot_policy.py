"""Pure policy illustration: no SQL connections, credentials or mutable data."""
from dataclasses import dataclass
import unittest


@dataclass(frozen=True)
class Snapshot:
    database: str
    read_only: bool | None
    updateability: str | None = None


def accepts(expected: str, catalog: Snapshot | None, target: Snapshot | None) -> bool:
    # Validate observations against an expected identity; equal but wrong is not good.
    return bool(expected and catalog is not None and target is not None
                and expected == catalog.database == target.database
                and catalog.read_only is True and target.read_only is True
                and target.updateability == "READ_ONLY")


class SnapshotTests(unittest.TestCase):
    def test_matching_snapshots(self):
        self.assertTrue(accepts("Demo", Snapshot("Demo", True),
                                Snapshot("Demo", True, "READ_ONLY")))

    def test_hard_failures(self):
        good_target = Snapshot("Demo", True, "READ_ONLY")
        for catalog, target in [
            (None, good_target),
            (Snapshot("Demo", True), None),
            (Snapshot("Other", True), Snapshot("Other", True, "READ_ONLY")),
            (Snapshot("Demo", False), good_target),
            (Snapshot("Demo", True), Snapshot("Demo", None, "READ_ONLY")),
            (Snapshot("Demo", True), Snapshot("Demo", True, "READ_WRITE")),
        ]:
            with self.subTest(catalog=catalog, target=target):
                self.assertFalse(accepts("Demo", catalog, target))


if __name__ == "__main__":
    unittest.main()
