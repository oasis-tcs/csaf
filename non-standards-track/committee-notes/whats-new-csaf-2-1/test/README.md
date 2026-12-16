# Test

`derive_tables.py` derives appendix D "Change Tables" (`prose/edit/src/change-tables.md`) and checks it, without network access:

1. It walks the CSAF 2.0 and CSAF 2.1 schemas in `referenced_schema/` and compares every element by path:
   type, reference, enum, const, pattern, format, length and item limits, uniqueness, default, closedness, and whether it is required.
   Titles and descriptions are not compared.
2. Every element of CSAF 2.0 that CSAF 2.1 no longer has needs an entry in `replacements.json`
   with its successor (an element of CSAF 2.1, or none) and an optional note.
3. It compares the test catalogs `test-catalog-csaf-v2.0-os.json` and `test-catalog-csaf-v2.1-cs01.json`
   (number and title of every test) and lists the renamed and the new tests; a removed test fails the check.

Run it from any directory with Python 3.10 or later and no further packages:

    python test/derive_tables.py            # check: exit 1 if the tables are stale or a successor entry is missing
    python test/derive_tables.py --write    # write the tables

`--refresh-catalogs` extracts the test catalogs again from the specification sources at their git tags
(`csaf-2.0-os` and `csaf-2.1-cs-01-20261109-rc1`); it needs git and this repository.
For a later stage of CSAF 2.1, copy its schemas into a new folder of `referenced_schema/`, adjust `NEW` and `CATALOGS`
in the script, and refresh.
