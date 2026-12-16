## Provider Metadata and Aggregator{#metadata-changes}

Provider metadata (`provider-metadata.json`):

- `maintained_from` and `maintained_until` state the period in which the provider maintains the metadata.
- A directory distribution is an object `directory` with a `url` and an optional `tlp_label`; it replaces `directory_url`.
- A ROLIE feed can state when it was `last_updated`.
- The TLP label of a feed refers to the TLP labels of the CSAF schema; `UNLABELED` is gone, as every document carries a label.
- The fingerprint of a public OpenPGP key is required.

Aggregator (`aggregator.json`):

- `maintained_from` and `maintained_until` are new, as in provider metadata.
- The `role` in the metadata of a listed party is required.
- `mirrors` is required for a CSAF publisher entry (see section [sec](#scope) on CSAF 2.0 Errata 01).

Appendices [sec](#provider-schema-changes) and [sec](#aggregator-schema-changes) list the changes element by element.
