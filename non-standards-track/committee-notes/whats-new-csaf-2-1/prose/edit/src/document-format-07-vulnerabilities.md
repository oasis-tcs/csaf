## Vulnerabilities{#vulnerability-changes}

### Metrics

`$.vulnerabilities[*].metrics` replaces `scores`.
Each metric names the `products` it applies to, an optional `source`, and a `content` with at least one of:

- `cvss_v2`, `cvss_v3`, and `cvss_v4`, per the FIRST CVSS JSON schemas [cite](#CVSS-v4.0),
- `epss`, with probability, percentile, and timestamp [cite](#EPSS),
- `ssvc_v2`, an SSVC selection list [cite](#SSVC),
- `qualitative_severity_rating`, one of `none`, `low`, `medium`, `high`, and `critical`, and
- `x_extensions`.

New tests check SSVC data (6.1.46 to 6.1.49), EPSS timestamps (6.1.51, 6.2.41), and the use of qualitative severity ratings (6.1.56, 6.2.47, 6.3.18).
Test 6.3.12 informs when CVSS v4.0 is missing.

### Weaknesses

`$.vulnerabilities[*].cwes` replaces `cwe`: a vulnerability can name several weaknesses,
each with the `version` of the CWE specification it was taken from.
Tests 6.2.23 to 6.2.26 check deprecated CWEs, the CWE version, and the CWE usage for vulnerability mapping.

### Dates

- `disclosure_date` replaces `release_date`, with the same meaning: when the vulnerability was disclosed to the public.
- `first_known_exploitation_dates` lists dates of first known exploitation, each with the date of the information and the products concerned.

### Product Status and Remediations

- The product status `unknown` is new: it is not known whether the products are affected, and no investigation is under way.
- The remediation categories `fix_planned` and `optional_patch` are new.
  An `optional_patch` comes from the original author of the product but is not needed to resolve the vulnerability,
  for example a dependency update for a product that is not affected; a `vendor_fix` resolves it.
- New tests reject contradicting remediations (6.1.35) and contradicting combinations of product status and remediation (6.1.36).

### IDs

An item of `$.vulnerabilities[*].ids` can refer to products and product groups.
The Registered Vulnerability ID System Collection (RVISC) lists known ID systems; tests 6.2.53 and 6.3.20 check IDs against it.
