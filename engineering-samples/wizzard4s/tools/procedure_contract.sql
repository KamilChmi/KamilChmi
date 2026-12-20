-- Read-only SQL validation query over synthetic, normalized metadata.
-- Fixture table schemas are documented in procedure_contract_test.py.
-- Contract interpretation: ordinals, argument names, parameter modes,
-- and canonical type tokens (including width/precision/scale) must match.
WITH differences AS (
    SELECT 'MISSING_PARAMETER' AS finding, e.ordinal
    FROM expected_parameter AS e
    LEFT JOIN observed_parameter AS o ON o.ordinal = e.ordinal
    WHERE o.ordinal IS NULL

    UNION ALL

    SELECT 'UNEXPECTED_PARAMETER', o.ordinal
    FROM observed_parameter AS o
    LEFT JOIN expected_parameter AS e ON e.ordinal = o.ordinal
    WHERE e.ordinal IS NULL

    UNION ALL

    SELECT 'NAME_MISMATCH', e.ordinal
    FROM expected_parameter AS e
    JOIN observed_parameter AS o ON o.ordinal = e.ordinal
    WHERE e.parameter_name <> o.parameter_name

    UNION ALL

    SELECT 'MODE_MISMATCH', e.ordinal
    FROM expected_parameter AS e
    JOIN observed_parameter AS o ON o.ordinal = e.ordinal
    WHERE e.parameter_mode <> o.parameter_mode

    UNION ALL

    SELECT 'TYPE_MISMATCH', e.ordinal
    FROM expected_parameter AS e
    JOIN observed_parameter AS o ON o.ordinal = e.ordinal
    WHERE e.type_signature <> o.type_signature
)
SELECT finding, ordinal
FROM differences
ORDER BY ordinal, finding;
