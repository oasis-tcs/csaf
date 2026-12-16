# Profiles{#profile-changes}

The profiles of CSAF 2.0 remain, with these changes:

- **Security Advisory** (`csaf_security_advisory`) additionally requires, for each vulnerability, a CVE or an item in `ids`,
  and for each product listed as `fixed`, the corresponding affected version.
- **Deprecated Security Advisory** (`csaf_deprecated_security_advisory`) is new and matches the CSAF 2.0 definition of Security Advisory.
  It serves documents converted from older versions and should not be used for new documents.
- **Withdrawn** (`csaf_withdrawn`) is new, for documents that are withdrawn:
  a note gives the reasoning for the withdrawal, the revision history keeps its earlier items,
  and the document holds no product tree and no vulnerabilities.
- **Superseded** (`csaf_superseded`) is new, for documents that are superseded:
  a note gives the reasoning for the supersession, an external reference points to the superseding document,
  the revision history keeps its earlier items, and the document holds no product tree and no vulnerabilities.
- **Vulnerability Report** (`csaf_vulnerability_report`) is new, for the exchange of a vulnerability report
  between discoverers, vendors, and coordinators during coordinated vulnerability disclosure.

Values of `$.document.category` starting with `csaf_deprecated_` mark official profiles that are deprecated;
test 6.2.38 warns about their use.
The subtests 6.1.27.12 to 6.1.27.20, 6.2.39, and 6.3.23 check the requirements of the new and changed profiles.
