# Migration{#migration}

## Producers{#migration-producers}

- Emit `$schema` and `csaf_version` `2.1`, and a TLP v2.0 label in every document.
- Write `metrics` instead of `scores`, `cwes` instead of `cwe`, `disclosure_date` instead of `release_date`,
  `purls` instead of `purl`, `product_paths` instead of `relationships`, and a `contact` object instead of `contact_details`.
- Record the disclosure process in `$.document.involvement`, with a `dl_vuln_id` for each vulnerability an action refers to.
- Check `model_numbers`, `serial_numbers`, and `skus`: a value meant as a prefix ends in `*`.
- Use `optional_patch` and `fix_planned` where they fit better than `vendor_fix` and `none_available`.
- Use the profiles Withdrawn and Superseded instead of conventions in title or category.
- Leave out properties the schema does not define, or move them into an extension.

## Consumers{#migration-consumers}

- Select the schema by `csaf_version` or `$schema`: a CSAF 2.0 document is not valid against the CSAF 2.1 schema.
- Read the new elements, in particular metrics other than CVSS, the product status `unknown`, product paths with several steps,
  and wildcards in model numbers, serial numbers, and stock keeping units.
- Stop processing a document with a critical extension the tool does not implement, unless the user forces it to continue.
- Find CSAF 2.1 provider metadata, during a provider's transition, at the versioned well-known URL.

## Converting Documents{#migration-conversion}

Conformance clause 18 of CSAF 2.1 specifies a converter from CSAF 2.0 to CSAF 2.1.
Besides the renamed and moved elements, it prescribes how to handle content that has no direct successor, among others:

- leap seconds become `59.999999` seconds,
- the branch category `legacy` becomes `product_name`, and stacked branch categories are resolved where possible,
- TLP labels map by table 6 of CSAF 2.1, and a missing label should become `TLP:CLEAR`,
- involvements become entities and actions, with statuses mapped by table 7 of CSAF 2.1,
- model numbers, serial numbers, and stock keeping units get an explicit `*` where they were implicitly open-ended,
- `vendor_fix` remediations for products that are not affected or fixed become `optional_patch`,
- security advisories that do not meet the stricter profile become Deprecated Security Advisories.

The converter warns about every change that is not a plain renaming, so that the issuing party can review the result.
