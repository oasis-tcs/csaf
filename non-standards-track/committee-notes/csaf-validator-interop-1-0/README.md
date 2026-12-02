# CSAF Validator Interoperability Version 1.0

This folder holds the Committee Note "CSAF Validator Interoperability Version 1.0" of the OASIS CSAF TC
(short name `csaf-validator-interop-v1.0`), a Non-Standards Track Work Product.

It gives guidance on common command line options, a common format for validation results,
and a common web service interface for CSAF validators.
It grows from the discussions in the issues
[1230](https://github.com/oasis-tcs/csaf/issues/1230),
[1231](https://github.com/oasis-tcs/csaf/issues/1231), and
[1478](https://github.com/oasis-tcs/csaf/issues/1478).

| Path                 | Contents                                                                             |
|:---------------------|:-------------------------------------------------------------------------------------|
| `prose/`             | The prose document: sources and build in `prose/edit/`, deliveries in `prose/share/` |
| `schema/`            | Machine-readable artifacts of this work product (OpenAPI description, profiles)      |
| `referenced_schema/` | Copies of external schemas this work product refers to                               |
| `examples/`          | Examples (requests, validation results)                                              |
| `test/`              | Tests of the schemas and examples                                                    |

To build the prose document, run `make release` in `prose/edit/` (see `prose/edit/README.md`).
