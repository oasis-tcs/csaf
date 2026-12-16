## Test Catalog{#test-catalog}

- **Renamed tests** follow the renamed elements: involvements became actions (6.1.24, 6.2.7), scores became metrics (6.2.3).
- **Obsolete tests** keep their section to keep the numbering stable:
  6.2.7 "Missing Date of the Action" and 6.2.10 "Missing TLP Label" are covered by the schema, which now requires both values.
- **New tests** cover the new elements (metrics, involvement, sharing groups, licenses, extensions, profiles),
  stricter rules for existing ones (date and time, branch categories, product version ranges, hash lengths, PURL qualifiers),
  and the use of external catalogs (CWE, SSVC decision points, RVISC, SPDX licenses).
- **Tests with subtests** group related checks under one number, for example 6.1.64 "Involvement Tests" and 6.3.21 "Extension Tests".

> Editor's note: tests that kept number and title but changed their scope, for example through the move from scores to metrics,
> are not yet listed.
