# CSAF 2.1 derive and check (post CS01)

This folder holds a second source for parts of CSAF 2.1 after Committee Specification 01: the tests of section 6,
the test suite index `testcases.json`, the presets of section 6.4 and the product status / remediation table are
written as records here, and derived from them.

What this folder is not:

- not CSAF 2.2 and not a draft of new normative text: it targets CSAF 2.1 post CS01 only;
- not a copy of the specification: `csaf_2.1/` stays the one tree that is edited, built and published;
- not a change of the published output: `make check` proves that the records give `csaf_2.1/` byte for byte,
  apart from the known differences listed in `records/known-differences.yaml` (today two editorial corrections).

State (2026-11-30, against `csaf_2.1/` of this branch): 209 derived files identical, 2 known differences, 0 problems.

## Quick start

From this folder, with a Python 3.11+ that has PyYAML (the CSAF dev environment has it):

```
make check python=$(PYENV_VERSION=csaf-2.1-dev-py-3-14-5 pyenv which python)
```

| Command      | What it does                                                                                       |
|--------------|----------------------------------------------------------------------------------------------------|
| `make check` | derive in memory, compare with `csaf_2.1/`; fails on any difference not listed as known (default)   |
| `make apply` | write the derived files into `csaf_2.1/` and the views into `views/`                                |
| `make views` | write only `views/` (applicability table, resolved presets, findings)                               |

`make check` changes no file. `make apply` writes into `csaf_2.1/` (including the known differences, so apply them
only once the editors agreed on them, then remove their entries).

## What to change for what

| To change ...                                              | edit ...                                             | then                               |
|------------------------------------------------------------|------------------------------------------------------|------------------------------------|
| the text, paths, examples or notes of a test (6.1 to 6.3)  | `records/tests/<id>.yaml`                            | `make apply`, commit both          |
| the official test files listed for a test                  | `fixtures:` (or `subtests:`) of that record          | `make apply` (writes testcases.json) |
| which document categories a test applies to                | `applies-to:` of that record (`only` / `except`)     | `make apply`                       |
| which presets a test belongs to                            | `topics:` of that record                             | `make apply` (writes the presets)  |
| a preset itself (a new one, a new selection)               | `records/presets.yaml`                               | `make apply`                       |
| a cell, row, column or ranking of the status / remediation table | `records/tables/status-remediation.yaml`       | `make apply`                       |
| a new test                                                 | a new `records/tests/<id>.yaml`; add the new section file to `csaf_2.1/prose/edit/etc/bind.txt` by hand | `make apply` |
| anything else (schema elements, conformance, distribution, ...) | `csaf_2.1/prose/edit/src/` as before (not derived) | nothing here                     |

Which file a record derives is in its `legacy:` (`file`, `number`); `grep -l 'file: tests-01-mndtr-06' records/tests/`
finds the record of a section file.

Editing a derived file of `csaf_2.1/` directly (the old way) still works for the build, but `make check` then reports
`differs from the records`: carry the change into the record (or undo it), until `make check` passes again.
A pull request that touches a derived file should touch its record too.

## When check fails

| Message                                         | Meaning and remedy                                                                          |
|-------------------------------------------------|---------------------------------------------------------------------------------------------|
| `differs from the records: <file>`              | `csaf_2.1/` and the records disagree: carry the change into the record, or run `make apply` after a record edit |
| `known difference no longer differs ...`        | a known correction was applied to `csaf_2.1/`: remove its entry from `records/known-differences.yaml` |
| `known difference names a file ...`             | an entry names a file no record derives: correct or remove the entry                         |
| `stale view: views/...`                         | run `make views`                                                                             |
| a table or preset message, then exit            | derive refuses inconsistent records (e.g. a table row that is not in the JSON schema enum): fix the record |

## The records

One record per test section, named by a stable `id` (a slug); the section number is kept under `legacy:`.

- `title` (and `anchor` where the heading carries an explicit one), `statement` (the SHALL sentence),
  `paths` (the relevant JSON paths; "path ... is" / "paths ... are" follows their number)
- `applies-to`: the document categories, `only: [...]` or `except: [...]` (values from `records/profiles.yaml`);
  absent means every category; `only: [csaf_base]` is the open CSAF Base profile (6.1.26)
- `topics`: what the test is about; presets select by them
- `examples` (`verdict`, `json`, `explanation`): the caption "Example N (which fails the test)" is generated
- `notes` (e.g. quick fixes), `fixtures` (the official test files), `subtests` (for sections made of sub-tests
  without sections of their own: 6.1.60, 6.2.50, 6.2.54, 6.3.19, 6.3.21)
- `kind: group` for sections that only structure tests (6.1.27, 6.1.64, ...); `status: obsolete` with `reason`
  for withdrawn tests (6.2.7, 6.2.10), kept so the numbers stay stable

`records/tables/status-remediation.yaml` holds the cells, the status groups and one `ranking`; the table and both
preference lists of "Vulnerabilities Property - Remediations" are derived from it. Derive refuses the table unless its
rows are exactly the remediation category enum of `csaf_2.1/json_schema/csaf.json` and its column members exactly the
product status properties (`schema:` in the record), and unless the ranking lists every allowed, then every
discouraged cell, each once.

`records/presets.yaml` defines presets as selections (by level, by topics, union, difference), never as lists of
section numbers; `views/presets.json` shows each preset resolved to test numbers.

## Known differences

`records/known-differences.yaml` lists what the records derive differently on purpose, each with its reason:

- 6.1.6: the restated "pairwise disjoint" SHALL sentence is left out (it stays in "Vulnerabilities Property -
  Product Status");
- 6.1.26: the skip list is sorted and the closing sentence precedes it, as in every other applicability block.

Both are editorial proposals; until the editors agree, `csaf_2.1/` keeps its text and `make check` accepts them.

## Switched off

The earlier variant of this folder (`variants/csaf_2.2-vision/`, a CSD04 copy) also derived material that is not
part of CSAF 2.1. It is not in this folder; the branch history keeps it (`csaf-2.2-refactor` up to commit 194ae179):

- conformance roles (producer, intermediary, consumer, validator), a new section 9.2 and a role line per
  conformance clause: new normative text, a topic for a later version of CSAF;
- derived test documents, one per cell of the status / remediation table, listed in `testcases.json`: switched off
  in the two records with a commented `# derive:` line; re-enabling it adds 42 test files and 73 `testcases.json` entries to `csaf_2.1/`.

## Files

| Path                              | Content                                                                     |
|-----------------------------------|-----------------------------------------------------------------------------|
| `bin/derive.py`                   | the derivation and the check (`--target` names another tree)                |
| `records/tests/`                  | 208 test records                                                            |
| `records/tables/`                 | the status / remediation table                                              |
| `records/presets.yaml`            | the presets                                                                 |
| `records/profiles.yaml`           | the document categories `applies-to` may name                               |
| `records/known-differences.yaml`  | accepted differences from `csaf_2.1/`                                       |
| `views/`                          | derived for reading, never edited: applicability, presets, findings         |
