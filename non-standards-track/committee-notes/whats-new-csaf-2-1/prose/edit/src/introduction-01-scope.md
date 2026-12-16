## Scope

This Committee Note compares two stages of the Common Security Advisory Framework:

- CSAF 2.0 as published as OASIS Standard [cite](#CSAF-v2.0), and
- CSAF 2.1 as approved as Committee Specification 01 [cite](#CSAF-v2.1).

The Errata 01 to CSAF 2.0 [cite](#csaf-v2.0-errata01) changes no CSAF document and only one name in the aggregator schema:
the `required` list of a CSAF publisher entry names `mirrors` instead of the undefined `mirror`.
Where this note states that `mirrors` became required, CSAF 2.0 Errata 01 already made that change.

The CSAF 2.1 specification is self-contained: this note does not add or change requirements.
It helps readers who know CSAF 2.0 to find what is new, what changed, and what is gone,
and it points to the sections of CSAF 2.1 that state the details.
It continues [cite](#What's-New-v2.0), which described the changes from CVRF 1.2 to CSAF 2.0.

Section [sec](#overview) summarizes the changes.
Sections [sec](#document-format) to [sec](#conformance) describe them by part of the specification.
Section [sec](#migration) gives guidance for moving from CSAF 2.0 to CSAF 2.1.
[sec](#change-tables) lists the changes of the JSON schemas and the tests element by element.

> Editor's note: CSAF 2.1 may see further stages before it becomes an OASIS Standard.
> This note follows the stage it names in [cite](#CSAF-v2.1); the tables of [sec](#change-tables) are derived from the schemas and
> test catalog of that stage and are re-derived for a later one.
