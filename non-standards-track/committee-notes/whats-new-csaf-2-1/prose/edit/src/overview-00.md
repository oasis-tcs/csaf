# Overview{#overview}

CSAF 2.1 keeps the structure of CSAF 2.0: a document with the parts `document`, `product_tree`, and `vulnerabilities`,
the same distribution model of publishers, providers, and aggregators, and tests in three groups.
The main changes are:

- **Metrics instead of scores.**
  `$.vulnerabilities[*].metrics` replaces `scores` and holds CVSS v2, v3, and v4.0, EPSS, SSVC, and a qualitative severity rating,
  each with the products it applies to and the source that determined it.
- **Involvement as a document-wide record.**
  Who did what in the disclosure of the vulnerabilities is stated once per document, as entities, entity groups, and actions.
  Actions refer to vulnerabilities through document-local vuln IDs.
- **New profiles.**
  Withdrawn and superseded documents and vulnerability reports have their own profiles.
  The profile Security Advisory requires a vulnerability ID and the affected version of each fixed product;
  the CSAF 2.0 definition stays available as profile Deprecated Security Advisory.
- **Extensions.**
  Extensions can be added in defined places, at the levels of the root, the document, a product, a vulnerability, and a metric.
  They follow a common content schema and come in the classes official, registered, and experimental.
- **Product tree.**
  Product paths replace relationships and can chain several steps.
  A product can carry several PURLs, and model numbers, serial numbers, and stock keeping units mark open-ended values explicitly.
- **Distribution and TLP.**
  Every document carries a TLP v2.0 label, `TLP:CLEAR` replaces `TLP:WHITE`, and `TLP:AMBER+STRICT` is new.
  A sharing group can name the audience of a document.
- **A stricter schema.**
  The schemas assert formats, close every object against additional properties, require unique items in lists of identifiers,
  and forbid leap seconds in dates.
- **Tests and validation.**
  The tests of CSAF 2.0 keep their numbers; many tests are added.
  Optional tests are now called recommended tests.
  Test presets and test result elevation make validation runs comparable between tools.
- **Distribution.**
  Requirements cover HTTP User-Agents, cross-origin access, and signature validity,
  provider metadata and aggregators state the period they are maintained,
  and a transition process guides providers from CSAF 2.0 to CSAF 2.1.
- **Safety, security, and data protection.**
  New considerations cover duplicate JSON keys, links, cross-origin access, complete and bounded validation,
  schemas named in documents, and personal data.
- **Conformance targets.**
  New targets cover the conversion from CSAF 2.0, libraries, downloaders, withdrawers, superseders, and extensions.
