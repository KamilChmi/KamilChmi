"""Offline Windows executable metadata policy using synthetic normalized receipts."""
from dataclasses import dataclass, replace
from uuid import UUID
import unittest


@dataclass(frozen=True)
class SymbolId:
    guid: UUID
    age: int


@dataclass(frozen=True)
class ExecutableMetadata:
    machine: int
    optional_header_magic: int
    dynamic_base: bool
    nx_compatible: bool
    no_seh: bool
    safe_seh_handlers_validated: int
    codeview: SymbolId | None


def valid_symbol(identity: SymbolId | None) -> bool:
    return (
        isinstance(identity, SymbolId)
        and isinstance(identity.guid, UUID)
        and identity.guid.int != 0
        and type(identity.age) is int
        and 0 < identity.age <= 0xFFFFFFFF
    )


def inspect_policy(
    metadata: ExecutableMetadata, debug_symbols: SymbolId | None
) -> tuple[str, ...]:
    """Apply one x86-only promotion policy, not a generic Windows requirement."""
    failures: list[str] = []
    if metadata.machine != 0x014C or metadata.optional_header_magic != 0x010B:
        failures.append("EXPECTED_X86_PE32")
    if metadata.dynamic_base is not True:
        failures.append("REQUIRE_DYNAMIC_BASE")
    if metadata.nx_compatible is not True:
        failures.append("REQUIRE_NX_COMPAT")
    if metadata.no_seh is not False:
        failures.append("UNEXPECTED_NO_SEH")
    if (type(metadata.safe_seh_handlers_validated) is not int
            or not 1 <= metadata.safe_seh_handlers_validated <= 0xFFFFFFFF):
        failures.append("REQUIRE_VALIDATED_X86_SAFESEH_HANDLERS")
    if not valid_symbol(metadata.codeview) or not valid_symbol(debug_symbols):
        failures.append("MISSING_OR_INVALID_SYMBOL_IDENTITY")
    elif metadata.codeview != debug_symbols:
        failures.append("SYMBOL_GUID_OR_AGE_MISMATCH")
    return tuple(failures)


class PolicyFixtures(unittest.TestCase):
    def setUp(self):
        self.symbols = SymbolId(UUID("641eeab4-7ef8-4d47-9001-a52fdec45337"), 2)
        self.image = ExecutableMetadata(0x014C, 0x010B, True, True, False, 3, self.symbols)

    def test_expected_local_policy(self):
        self.assertEqual(inspect_policy(self.image, self.symbols), ())

    def test_declines_wrong_architecture_and_rejects_missing_mitigations(self):
        candidate = replace(self.image, machine=0x8664, optional_header_magic=0x020B,
                            dynamic_base=False, nx_compatible=False,
                            safe_seh_handlers_validated=0)
        self.assertEqual(inspect_policy(candidate, self.symbols), (
            "EXPECTED_X86_PE32", "REQUIRE_DYNAMIC_BASE", "REQUIRE_NX_COMPAT",
            "REQUIRE_VALIDATED_X86_SAFESEH_HANDLERS",
        ))

    def test_declines_mismatching_guid_or_age(self):
        for other in (replace(self.symbols, age=3),
                      replace(self.symbols, guid=UUID(int=1))):
            with self.subTest(other=other):
                self.assertEqual(inspect_policy(self.image, other), (
                    "SYMBOL_GUID_OR_AGE_MISMATCH",
                ))

    def test_declines_absent_or_empty_symbols(self):
        for other in (None, SymbolId(UUID(int=0), 2), replace(self.symbols, age=0)):
            with self.subTest(other=other):
                self.assertEqual(inspect_policy(self.image, other), (
                    "MISSING_OR_INVALID_SYMBOL_IDENTITY",
                ))

    def test_declines_no_seh_even_with_positive_handler_receipt(self):
        candidate = replace(self.image, no_seh=True)
        self.assertEqual(inspect_policy(candidate, self.symbols), (
            "UNEXPECTED_NO_SEH",
        ))

    def test_does_not_treat_boolean_as_handler_count(self):
        candidate = replace(self.image, safe_seh_handlers_validated=True)
        self.assertEqual(inspect_policy(candidate, self.symbols), (
            "REQUIRE_VALIDATED_X86_SAFESEH_HANDLERS",
        ))


if __name__ == "__main__":
    unittest.main()
