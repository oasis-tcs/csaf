
![](https://docs.oasis-open.org/templates/OASISLogo-v3.0.png)

# What's New in CSAF Version 2.1<a id='what-s-new-in-csaf-version-2-1'></a>

## Committee Note Draft 01<a id='committee-note-draft-01'></a>

## 16 December 2026<a id='16-december-2026'></a>

#### This stage<a id='this-stage'></a>
<https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/cnd01/whats-new-csaf-v2.1-cnd01.md> (Authoritative) \
<https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/cnd01/whats-new-csaf-v2.1-cnd01.html> \
<https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/cnd01/whats-new-csaf-v2.1-cnd01.pdf>

#### Previous stage<a id='previous-stage'></a>
N/A

#### Latest stage<a id='latest-stage'></a>
<https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/whats-new-csaf-v2.1.md> (Authoritative) \
<https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/whats-new-csaf-v2.1.html> \
<https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/whats-new-csaf-v2.1.pdf>

#### Technical Committee<a id='technical-committee'></a>
[OASIS Common Security Advisory Framework (CSAF) TC](https://www.oasis-open.org/committees/csaf/)

#### Chairs<a id='chairs'></a>
Justin Murphy (justin.murphy@mail.cisa.dhs.gov), [DHS Cybersecurity and Infrastructure Security Agency (CISA)](https://www.cisa.gov) \
Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/)

#### Editors<a id='editors'></a>
Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/) \
Thomas Schmidt (thomas.schmidt@bsi.bund.de), [Federal Office for Information Security (BSI) Germany](https://www.bsi.bund.de/)

#### Related work<a id='related-work'></a>
This document is related to:

- _Common Security Advisory Framework Version 2.0_. Edited by Langley Rock, Stefan Hagen, and Thomas Schmidt. 18 November 2022. OASIS Standard. <https://docs.oasis-open.org/csaf/csaf/v2.0/os/csaf-v2.0-os.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf/v2.0/csaf-v2.0.html>.
- _Common Security Advisory Framework Version 2.1_. Edited by Stefan Hagen and Thomas Schmidt. 09 November 2026. OASIS Committee Specification 01. <https://docs.oasis-open.org/csaf/csaf/v2.1/cs01/csaf-v2.1-cs01.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html>.
- _What's New in CSAF Version 2.0_. Edited by Martin Prpic, Stefan Hagen, and Thomas Schmidt. 05 November 2021. OASIS Committee Note 01. <https://docs.oasis-open.org/csaf/whats-new-csaf/v2.0/cn01/whats-new-csaf-v2.0-cn01.html>. Latest stage: <https://docs.oasis-open.org/csaf/whats-new-csaf/v2.0/whats-new-csaf-v2.0.html>.

#### Abstract<a id='abstract'></a>
This document describes the changes between _Common Security Advisory Framework Version 2.0_ and _Common Security Advisory Framework Version 2.1_:
the document format, profiles, tests, distribution, and conformance targets.
It gives an overview for readers who know CSAF 2.0, guidance for migrating producers, consumers, and providers,
and tables that compare the JSON schemas and the tests of both versions element by element.

#### Status<a id='status'></a>
This is a Non-Standards Track Work Product. The patent provisions of the OASIS IPR Policy do not apply.

This document was last revised or approved by the OASIS Common Security Advisory Framework (CSAF) TC on the above date. The level of approval is also listed above. Check the "Latest stage" location noted above for possible later revisions of this document. Any other numbered Versions and other technical work produced by the Technical Committee (TC) are listed at <https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=csaf#technical>.

TC members should send comments on this document to the TC's email list. Others should send comments to the TC's public comment list, after subscribing to it by following the instructions at the "Send A Comment" button on the TC's web page at <https://www.oasis-open.org/committees/csaf/>.

#### Citation format<a id='citation-format'></a>
When referencing this document the following citation format should be used:

**[What's-New-v2.1]**

_What's New in CSAF Version 2.1_. Edited by Stefan Hagen and Thomas Schmidt. 16 December 2026. OASIS Committee Note Draft 01. <https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/cnd01/whats-new-csaf-v2.1-cnd01.html>. Latest stage: <https://docs.oasis-open.org/csaf/whats-new-csaf/v2.1/whats-new-csaf-v2.1.html>.

---

## Notices<a id='notices'></a>

Copyright © OASIS Open 2026. All Rights Reserved.

All capitalized terms in the following text have the meanings assigned to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR Policy"). The full [Policy](https://www.oasis-open.org/policies-guidelines/ipr/) may be found at the OASIS website.

This document and translations of it may be copied and furnished to others, and derivative works that comment on or otherwise explain it or assist in its implementation may be prepared, copied, published, and distributed, in whole or in part, without restriction of any kind, provided that the above copyright notice and this section are included on all such copies and derivative works. However, this document itself may not be modified in any way, including by removing the copyright notice or references to OASIS, except as needed for the purpose of developing any document or deliverable produced by an OASIS Technical Committee (in which case the rules applicable to copyrights, as set forth in the OASIS IPR Policy, must be followed) or as required to translate it into languages other than English.

The limited permissions granted above are perpetual and will not be revoked by OASIS or its successors or assigns.

This document and the information contained herein is provided on an "AS IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE.

The name "OASIS" is a trademark of [OASIS](https://www.oasis-open.org/), the owner and developer of this document, and should be used only to refer to the organization and its official outputs. OASIS welcomes reference to, and implementation and use of, documents, while reserving the right to enforce its marks against misleading uses. Please see <https://www.oasis-open.org/policies-guidelines/trademark/> for above guidance.

-------

# Table of Contents

1. [Introduction](#introduction)  
	1.1 [Scope](#scope)  
	1.2 [Terminology](#terminology)  
2. [Overview](#overview)  
3. [Document Format](#document-format)  
	3.1 [Schema Dialect and Validation](#schema-dialect-and-validation)  
	3.2 [Date and Time](#date-and-time-changes)  
	3.3 [Distribution and Sharing](#document-distribution-and-sharing)  
	3.4 [Publisher, Contact, and License](#publisher-contact-and-license)  
	3.5 [Involvement](#involvement)  
	3.6 [Product Tree](#product-tree)  
		3.6.1 [Product Paths](#product-paths)  
		3.6.2 [Branches](#branches)  
		3.6.3 [Product Identification Helper](#product-identification-helper)  
	3.7 [Vulnerabilities](#vulnerability-changes)  
		3.7.1 [Metrics](#metrics)  
		3.7.2 [Weaknesses](#weaknesses)  
		3.7.3 [Dates](#dates)  
		3.7.4 [Product Status and Remediations](#product-status-and-remediations)  
		3.7.5 [IDs](#ids)  
	3.8 [Extensions](#extension-changes)  
	3.9 [Size of Documents](#size-changes)  
4. [Profiles](#profile-changes)  
5. [Additional Conventions](#convention-changes)  
6. [Tests](#test-changes-overview)  
	6.1 [Test Catalog](#test-catalog)  
	6.2 [Test Presets and Test Result Elevation](#test-presets-and-elevation)  
7. [Distribution](#distribution-changes)  
	7.1 [Requirements](#requirement-changes)  
	7.2 [Provider Metadata and Aggregator](#metadata-changes)  
	7.3 [Transition from CSAF 2.0](#transition)  
8. [Safety, Security, and Data Protection](#safety-changes)  
9. [Conformance](#conformance)  
10. [Migration](#migration)  
	10.1 [Producers](#migration-producers)  
	10.2 [Consumers](#migration-consumers)  
	10.3 [Converting Documents](#migration-conversion)  

Appendix A. [References](#references)  
	A.1 [Normative References](#normative-references)  
	A.2 [Informative References](#informative-references)  
Appendix B. [Acknowledgments](#acknowledgments)  
Appendix C. [Revision History](#revision-history)  
Appendix D. [Change Tables](#change-tables)  
	D.1 [CSAF Schema](#csaf-schema-changes)  
		D.1.1 [New Elements](#new-csaf-elements)  
		D.1.2 [Changed Elements](#changed-csaf-elements)  
		D.1.3 [Removed Elements](#removed-csaf-elements)  
	D.2 [Provider Metadata Schema](#provider-schema-changes)  
		D.2.1 [New Elements](#new-provider-elements)  
		D.2.2 [Changed Elements](#changed-provider-elements)  
		D.2.3 [Removed Elements](#removed-provider-elements)  
	D.3 [Aggregator Schema](#aggregator-schema-changes)  
		D.3.1 [New Elements](#new-aggregator-elements)  
		D.3.2 [Changed Elements](#changed-aggregator-elements)  
		D.3.3 [Removed Elements](#removed-aggregator-elements)  
	D.4 [Tests](#test-changes)  
		D.4.1 [Renamed Tests](#renamed-tests)  
		D.4.2 [New Tests](#new-tests)  


-------

# 1. Introduction<a id='introduction'></a>

(This Committee Note is non-normative.
Where it describes a requirement, the CSAF specification it cites is authoritative.)

## 1.1 Scope<a id='scope'></a>

This Committee Note compares two stages of the Common Security Advisory Framework:

- CSAF 2.0 as published as OASIS Standard \[[CSAF-v2.0](#CSAF-v2.0)\], and
- CSAF 2.1 as approved as Committee Specification 01 \[[CSAF-v2.1](#CSAF-v2.1)\].

The Errata 01 to CSAF 2.0 \[[csaf-v2.0-errata01](#csaf-v2.0-errata01)\] changes no CSAF document and only one name in the aggregator schema:
the `required` list of a CSAF publisher entry names `mirrors` instead of the undefined `mirror`.
Where this note states that `mirrors` became required, CSAF 2.0 Errata 01 already made that change.

The CSAF 2.1 specification is self-contained: this note does not add or change requirements.
It helps readers who know CSAF 2.0 to find what is new, what changed, and what is gone,
and it points to the sections of CSAF 2.1 that state the details.
It continues \[[What's-New-v2.0](#What's-New-v2.0)\], which described the changes from CVRF 1.2 to CSAF 2.0.

Section [2](#overview) summarizes the changes.
Sections [3](#document-format) to [9](#conformance) describe them by part of the specification.
Section [10](#migration) gives guidance for moving from CSAF 2.0 to CSAF 2.1.
[Appendix D](#change-tables) lists the changes of the JSON schemas and the tests element by element.

> Editor's note: CSAF 2.1 may see further stages before it becomes an OASIS Standard.
> This note follows the stage it names in \[[CSAF-v2.1](#CSAF-v2.1)\]; the tables of [Appendix D](#change-tables) are derived from the schemas and
> test catalog of that stage and are re-derived for a later one.

## 1.2 Terminology<a id='terminology'></a>

This Committee Note uses the terms of \[[CSAF-v2.1](#CSAF-v2.1)\].
The following additional terms are used in this document:

Element
:    A property of a JSON schema, named by its path, for example `$.document.tracking.id`.
     A definition is named by `$['$defs']` followed by its name, for example `$['$defs'].branches_t`.

Successor
:    The element of CSAF 2.1 that takes over the content of a CSAF 2.0 element that no longer exists.

# 2. Overview<a id='overview'></a>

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

# 3. Document Format<a id='document-format'></a>

This section describes the changes of the CSAF document and its JSON schema by topic.
Appendix [D.1](#csaf-schema-changes) lists every new, changed, and removed element.

## 3.1 Schema Dialect and Validation<a id='schema-dialect-and-validation'></a>

Both versions use the JSON Schema 2020-12 dialect.
CSAF 2.1 adds a metaschema (`meta.json`) that requires the format-assertion vocabulary,
so that a value with a `format` such as `date-time`, `email`, or `uri` is validated, not just annotated (section 2.2 of CSAF 2.1).
All CSAF 2.1 schemas use this metaschema.

Further changes apply across the schema:

- A CSAF 2.1 document states its schema in the new top-level property `$schema`.
  Provider metadata and aggregators carry the same property.
- Every object is closed: a property not defined by the schema makes a document invalid.
  CSAF 2.0 left many objects open, and its test 6.2.20 "Additional Properties" reported such properties as a warning.
- Lists whose items identify something are unique: hashes, file hashes, SBOM URLs, stock keeping units, generic URIs, and others.
- `csaf_version` has the single value `2.1`.

## 3.2 Date and Time<a id='date-and-time-changes'></a>

CSAF 2.1 states the rules for `date-time` values in a section of their own (section 2.3 of CSAF 2.1):
the separator `T` and the zone designator `Z` are upper case, an empty time zone is not allowed, and the ABNF of RFC 3339 applies.
Leap seconds are not allowed, as most libraries do not support them.
Test 6.1.37 "Date and Time" checks these rules.

## 3.3 Distribution and Sharing<a id='document-distribution-and-sharing'></a>

`$.document.distribution` and its `tlp` object are required.
The TLP label follows TLP v2.0 \[[TLP-v2.0](#TLP-v2.0)\]: `CLEAR` replaces `WHITE`, and `AMBER+STRICT` is new.
The schema gives the label the default `CLEAR`.
CSAF 2.0 test 6.2.10 "Missing TLP label" is therefore obsolete.

The new `$.document.distribution.sharing_group` names, by a UUID and an optional name, the group a document is intended to be shared with.
The Max UUID (with the name `Public`) and the Nil UUID are reserved for implementation-specific use:
the former for `TLP:CLEAR` documents, the latter for documents that shall not be shared, such as drafts.
Tests 6.1.38 to 6.1.41 and 6.2.28 to 6.2.30 check the use of sharing groups.

## 3.4 Publisher, Contact, and License<a id='publisher-contact-and-license'></a>

The free text `$.document.publisher.contact_details` of CSAF 2.0 is replaced by the object `$.document.publisher.contact`
(type `$['$defs'].contact_t`) with the properties `details`, `email`, `public_openpgp_key_url`, and `url`.
The same type describes the contact of an entity in the involvement.

The publisher category `multiplier` is new, for parties that pass on information of others.

The new `$.document.license_expression` states the license of the document as an SPDX license expression \[[SPDX-License-Expressions](#SPDX-License-Expressions)\].
Tests 6.1.54, 6.1.55, and 6.2.43 to 6.2.46 check license expressions and license texts.

## 3.5 Involvement<a id='involvement'></a>

In CSAF 2.0, each vulnerability listed its `involvements`: a party, a status, and optionally a date and a summary.
CSAF 2.1 replaces them with `$.document.involvement`, which describes the disclosure process once for the whole document:

- `entities` lists the parties, each with an `entity_id`, a category, and optionally a name and a contact.
  New categories are `adversary`, `multiplier`, `public`, and `reporting_authority`.
- `entity_groups` names groups of entities that are referred to together.
- `actions` lists what happened or is planned, each with an `action_id`, a category, a status, a date, and the acting entities,
  and as needed the receiving entities, the actions referred to, the vulnerabilities concerned, and the products concerned.
  The date of an action is required.

A vulnerability gets the new property `dl_vuln_id`, a document-local ID through which actions refer to it.
The tests 6.1.64, 6.1.65, 6.2.56, 6.2.57, and 6.3.26 with their subtests check the consistency of entities, groups, actions, and IDs.
Table 7 of CSAF 2.1 maps the CSAF 2.0 involvement status to the status and category of an action.

## 3.6 Product Tree<a id='product-tree'></a>

### 3.6.1 Product Paths<a id='product-paths'></a>

`$.product_tree.product_paths` replaces `$.product_tree.relationships`.
A product path starts at a `beginning_product_reference` and continues through a list of `subpaths`,
each with a relationship category and a `next_product_reference`; the product it defines is given in `full_product_name`.
A CSAF 2.0 relationship is a product path with one subpath.
Appendix D of CSAF 2.1 shows when chained product paths can be collapsed.

### 3.6.2 Branches<a id='branches'></a>

The branch category `platform` is new; the category `legacy` is removed.
CSAF 2.1 adds conventions on branch recursion and on hardware and software in the product tree (sections 5.5 and 5.6 of CSAF 2.1),
and tests that reject stacked branch categories (6.1.57) and `product_version` and `product_version_range` in one path (6.1.58).

### 3.6.3 Product Identification Helper<a id='product-identification-helper'></a>

- `purls` replaces `purl`: a product can be identified by several PURLs, and test 6.1.42 checks their qualifiers.
- A value in `model_numbers`, `serial_numbers`, or `skus` spans the whole identifier from its first to its last character.
  The wildcards `?` (one character) and `*` (zero or more characters) exclude positions from matching, and `\` escapes them.
  CSAF 2.0 treated these values as implicitly open-ended, which made a match of fixed length impossible.
- The patterns of `cpe` and of hash values are revised; a hash algorithm follows a pattern of its own, and test 6.1.63 checks
  that a hash value has the length of its algorithm.
- `hashes`, `file_hashes`, `sbom_urls`, `skus`, and `x_generic_uris` have unique items.

Notes can refer to products and product groups (`product_ids`, `group_ids` in `$['$defs'].notes_t`),
so a note can state that it applies to some products only.

## 3.7 Vulnerabilities<a id='vulnerability-changes'></a>

### 3.7.1 Metrics<a id='metrics'></a>

`$.vulnerabilities[*].metrics` replaces `scores`.
Each metric names the `products` it applies to, an optional `source`, and a `content` with at least one of:

- `cvss_v2`, `cvss_v3`, and `cvss_v4`, per the FIRST CVSS JSON schemas \[[CVSS-v4.0](#CVSS-v4.0)\],
- `epss`, with probability, percentile, and timestamp \[[EPSS](#EPSS)\],
- `ssvc_v2`, an SSVC selection list \[[SSVC](#SSVC)\],
- `qualitative_severity_rating`, one of `none`, `low`, `medium`, `high`, and `critical`, and
- `x_extensions`.

New tests check SSVC data (6.1.46 to 6.1.49), EPSS timestamps (6.1.51, 6.2.41), and the use of qualitative severity ratings (6.1.56, 6.2.47, 6.3.18).
Test 6.3.12 informs when CVSS v4.0 is missing.

### 3.7.2 Weaknesses<a id='weaknesses'></a>

`$.vulnerabilities[*].cwes` replaces `cwe`: a vulnerability can name several weaknesses,
each with the `version` of the CWE specification it was taken from.
Tests 6.2.23 to 6.2.26 check deprecated CWEs, the CWE version, and the CWE usage for vulnerability mapping.

### 3.7.3 Dates<a id='dates'></a>

- `disclosure_date` replaces `release_date`, with the same meaning: when the vulnerability was disclosed to the public.
- `first_known_exploitation_dates` lists dates of first known exploitation, each with the date of the information and the products concerned.

### 3.7.4 Product Status and Remediations<a id='product-status-and-remediations'></a>

- The product status `unknown` is new: it is not known whether the products are affected, and no investigation is under way.
- The remediation categories `fix_planned` and `optional_patch` are new.
  An `optional_patch` comes from the original author of the product but is not needed to resolve the vulnerability,
  for example a dependency update for a product that is not affected; a `vendor_fix` resolves it.
- New tests reject contradicting remediations (6.1.35) and contradicting combinations of product status and remediation (6.1.36).

### 3.7.5 IDs<a id='ids'></a>

An item of `$.vulnerabilities[*].ids` can refer to products and product groups.
The Registered Vulnerability ID System Collection (RVISC) lists known ID systems; tests 6.2.53 and 6.3.20 check IDs against it.

## 3.8 Extensions<a id='extension-changes'></a>

CSAF 2.0 had no defined way to add content beyond its schema.
CSAF 2.1 allows extensions in the property `x_extensions` at defined levels: the root, the document, a full product name,
a vulnerability, and the content of a metric (section 2.4 of CSAF 2.1).

Each extension has a `$schema`, a `category`, a `critical` flag, and its `content`, as defined by the extension content schema.
A CSAF Extension Schema is validated by the extension metaschema, and extension metadata describe requirements and incompatibilities for tools.
Extensions are official (specified by the CSAF TC), registered (specified by a named party and registered with the CSAF TC),
or experimental (not for production).

Conformance clauses 28 to 36 define extensions and their schemas, tests, specifications, bundles, packages, and collections.
Tests 6.1.60, 6.2.54, and 6.3.21 with their subtests check extensions.

## 3.9 Size of Documents<a id='size-changes'></a>

Appendix C of CSAF 2.1 keeps the soft limits for the size of CSAF documents and their values.
It changes the following:

- The guidance is informative and says so in its wording: "should" and "should not" replace the SHOULD and SHOULD NOT of CSAF 2.0.
- The example limit for the file size is 150 MiB instead of 15 MB, and the file size includes the extensions used in the document.
- The limits for arrays, strings, enums, and URIs keep their values.
  The lists name the elements of CSAF 2.1, such as involvement, metrics, product paths, and extensions,
  as JSONPath expressions instead of the slash paths of CSAF 2.0.
- The structures in the `content` of an extension are not covered, as they depend on the extension.
  Boolean values are not covered either.
- `anyOf` and `allOf` of `const` values count as enums.
- Two subsections are new: Const (the `$schema` URL has at most 150 characters, other constant values at most 50)
  and UUID Length (at most 50 characters).

# 4. Profiles<a id='profile-changes'></a>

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

# 5. Additional Conventions<a id='convention-changes'></a>

CSAF 2.1 adds conventions to section 5:

- **Usage of Markdown**: the fields in which GitHub-flavored Markdown may be used are listed explicitly.
- **Branch recursion**: a path through `branches` has at most 30 levels; test 6.1.34 checks the depth.
- **Hardware and software**: a product consisting of hardware and software is described as two products,
  combined through a product path; test 6.2.31 checks this.

# 6. Tests<a id='test-changes-overview'></a>

The tests of CSAF 2.1 keep the three groups of CSAF 2.0.
The group of optional tests (section 6.2) is renamed to recommended tests.
Every CSAF 2.0 test keeps its number; appendix [D.4](#test-changes) lists the renamed and the new tests.

## 6.1 Test Catalog<a id='test-catalog'></a>

- **Renamed tests** follow the renamed elements: involvements became actions (6.1.24, 6.2.7), scores became metrics (6.2.3).
- **Obsolete tests** keep their section to keep the numbering stable:
  6.2.7 "Missing Date of the Action" and 6.2.10 "Missing TLP Label" are covered by the schema, which now requires both values.
- **New tests** cover the new elements (metrics, involvement, sharing groups, licenses, extensions, profiles),
  stricter rules for existing ones (date and time, branch categories, product version ranges, hash lengths, PURL qualifiers),
  and the use of external catalogs (CWE, SSVC decision points, RVISC, SPDX licenses).
- **Tests with subtests** group related checks under one number, for example 6.1.64 "Involvement Tests" and 6.3.21 "Extension Tests".

> Editor's note: tests that kept number and title but changed their scope, for example through the move from scores to metrics,
> are not yet listed.

## 6.2 Test Presets and Test Result Elevation<a id='test-presets-and-elevation'></a>

CSAF 2.1 names sets of tests as **test presets** (section 6.4 of CSAF 2.1):

- `mandatory`, `recommended`, and `informative` follow the three groups;
- `schema`, `basic`, `extended`, `full`, and `additional` follow the validator conformance targets;
- further presets, such as `external-request-free`, `consistent-date-times`, `ssvc`, and `extensions`, select tests by purpose.

Names of presets not defined by the specification start with `x_` (validator specific) or `org_` (defined by an organization).

**Test result elevation** (section 6.5 of CSAF 2.1) turns warnings or information into errors, or information into warnings,
for all or selected tests, before the validator determines the overall result.
This lets an issuing party enforce recommended tests, for example in a build pipeline.

The validator conformance targets are defined through these presets, and a basic validator now also checks formats.

# 7. Distribution<a id='distribution-changes'></a>

The roles and the retrieval of CSAF 2.0 stay; this section describes the changed and new requirements,
the changes of provider metadata and aggregators, and the transition between the versions.

## 7.1 Requirements<a id='requirement-changes'></a>

- Requirements 4 and 5 use TLP v2.0: requirement 4 concerns `TLP:CLEAR`, requirement 5 adds `TLP:AMBER+STRICT` to the labels
  that need access protection.
- Requirement 19 "Signatures" requires ASCII armored signatures that remain valid for at least 30 days, ideally 90 days,
  and tells tools how to report signatures that expire sooner.
- Requirement 24 "HTTP User-Agent" is new: access to CSAF files does not depend on the User-Agent,
  except for temporary blocking during a security incident.
- Requirement 25 "Access-Control-Allow-Origin" is new: the server should allow cross-origin access, so that browser-based clients can retrieve CSAF data.
- Section 7.3.3 of CSAF 2.1 describes how to find an `aggregator.json`.

## 7.2 Provider Metadata and Aggregator<a id='metadata-changes'></a>

Provider metadata (`provider-metadata.json`):

- `maintained_from` and `maintained_until` state the period in which the provider maintains the metadata.
- A directory distribution is an object `directory` with a `url` and an optional `tlp_label`; it replaces `directory_url`.
- A ROLIE feed can state when it was `last_updated`.
- The TLP label of a feed refers to the TLP labels of the CSAF schema; `UNLABELED` is gone, as every document carries a label.
- The fingerprint of a public OpenPGP key is required.

Aggregator (`aggregator.json`):

- `maintained_from` and `maintained_until` are new, as in provider metadata.
- The `role` in the metadata of a listed party is required.
- `mirrors` is required for a CSAF publisher entry (see section [1.1](#scope) on CSAF 2.0 Errata 01).

Appendices [D.2](#provider-schema-changes) and [D.3](#aggregator-schema-changes) list the changes element by element.

## 7.3 Transition from CSAF 2.0<a id='transition'></a>

Section 7.4 of CSAF 2.1 recommends a transition period in which a provider serves both versions:

1. The provider announces the beginning of the transition, the roll-over date at which CSAF 2.1 becomes authoritative,
   and the end after which CSAF 2.0 is no longer maintained.
2. Provider metadata for each version is served at `/.well-known/csaf/v2.0/provider-metadata.json` and
   `/.well-known/csaf/v2.1/provider-metadata.json`; the unversioned well-known URL serves the authoritative version, without redirects.
3. Before the roll-over date, the provider converts its CSAF 2.0 documents.
4. After the end of the transition, the CSAF 2.0 files are removed or made inaccessible and may be archived
   at `/.well-known/csaf/archive/`, for example as `v2.0.tar.zst` with a hash.

Aggregators follow a corresponding process (section 7.4.4 of CSAF 2.1).

# 8. Safety, Security, and Data Protection<a id='safety-changes'></a>

Section 8 of CSAF 2.1 keeps the considerations of CSAF 2.0:
the security considerations of JSON from RFC 8259, no HTML in messages, hardened Markdown processors,
disabled or sanitized HTML, a fallback to plain text, and no value of a CSAF document run as code.
It adds the following:

- **A general requirement.**
  All safety, security, and data protection requirements relevant to the context in which CSAF documents are used
  are translated into, and enforced through, CSAF implementations and processes.
- **Duplicate JSON keys.**
  RFC 8259 asks for unique keys but does not enforce them.
  A tool might display one value of a duplicate key and process the other, so CSAF tools should handle duplicate keys appropriately.
- **Markdown and links.**
  Messages use GitHub-flavored Markdown, where CSAF 2.0 named all variants of Markdown.
  Links are treated apart from HTML: CSAF consumers either remove all actions from links,
  or make only those links actionable that are known to be safe.
  The example of dangerous HTML is now `data:image/svg+xml`, the example of a dangerous link `javascript:`.
- **Cross-origin access.**
  Requirement 25 (section 7.1.25 of CSAF 2.1) allows the wildcard or named domains in `Access-Control-Allow-Origin`.
  Section 8 explains why named domains carry the higher risk: browsers may send credentials to them,
  the server needs more code and configuration, and the list can reveal internal structures.
  The header should only be served on files and directories with CSAF data,
  and restricted feeds should use authentication that browsers do not send when the wildcard is used.
- **Validation.**
  A CSAF validator evaluates every element a JSONPath expression selects,
  and does not stop after the first one unless a non-default option tells it to.
  JSON Pointer (RFC 6901) is recommended to refer to an element of a CSAF document.
  CSAF tools have carefully chosen default options.
  Against denial of service, a validator is recommended to limit the number of messages of a test or a run,
  and it then indicates that more messages may have been suppressed.
- **Schemas from documents.**
  CSAF producers, consumers, and validators should not retrieve the JSON schemas a document names from their URLs.
  An option to load missing schemas is never the default and comes with a warning about its risks.
  Tools should keep local copies of the schemas they need, and of the data from registries and other sources,
  and check them for updates, such as errata, at least before each release.
- **Personal data.**
  Names in acknowledgments and email addresses in involvement can be personally identifiable information.
  The issuing party ensures that it is allowed to publish them;
  consent of the acknowledged party makes this possible.

# 9. Conformance<a id='conformance'></a>

The conformance targets of CSAF 2.0 remain, several with extended requirements.
New conformance targets are:

- CSAF 2.0 to CSAF 2.1 Converter (clause 18),
- CSAF Library, and CSAF Library with Basic, Extended, or Full Validation (clauses 19 to 22),
- CSAF Downloader (clause 23),
- CSAF Withdrawer and CSAF Superseder (clauses 24 and 25),
- CSAF RVISC ID Updater (clause 26),
- CSAF Additional Test (clause 27), and
- CSAF Extension and its schema, overlay test, additional test, test, specification, bundle, package, and collection (clauses 28 to 36).

The validator targets (clauses 14 to 16) are defined through test presets, include format validation, and may offer test result elevation.

# 10. Migration<a id='migration'></a>

## 10.1 Producers<a id='migration-producers'></a>

- Emit `$schema` and `csaf_version` `2.1`, and a TLP v2.0 label in every document.
- Write `metrics` instead of `scores`, `cwes` instead of `cwe`, `disclosure_date` instead of `release_date`,
  `purls` instead of `purl`, `product_paths` instead of `relationships`, and a `contact` object instead of `contact_details`.
- Record the disclosure process in `$.document.involvement`, with a `dl_vuln_id` for each vulnerability an action refers to.
- Check `model_numbers`, `serial_numbers`, and `skus`: a value meant as a prefix ends in `*`.
- Use `optional_patch` and `fix_planned` where they fit better than `vendor_fix` and `none_available`.
- Use the profiles Withdrawn and Superseded instead of conventions in title or category.
- Leave out properties the schema does not define, or move them into an extension.

## 10.2 Consumers<a id='migration-consumers'></a>

- Select the schema by `csaf_version` or `$schema`: a CSAF 2.0 document is not valid against the CSAF 2.1 schema.
- Read the new elements, in particular metrics other than CVSS, the product status `unknown`, product paths with several steps,
  and wildcards in model numbers, serial numbers, and stock keeping units.
- Stop processing a document with a critical extension the tool does not implement, unless the user forces it to continue.
- Find CSAF 2.1 provider metadata, during a provider's transition, at the versioned well-known URL.

## 10.3 Converting Documents<a id='migration-conversion'></a>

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

# Appendix A. References<a id='references'></a>

This appendix contains the references that are used in this document.

While any hyperlinks included in this appendix were valid at the time of publication, OASIS cannot guarantee their long-term validity.

## A.1 Normative References<a id='normative-references'></a>

**\[**<span id="The following documents are referenced in such a way that some or all of their content constitutes requirements of this document." class="anchor"></span>**The following documents are referenced in such a way that some or all of their content constitutes requirements of this document.\]** 

**\[**<span id="CSAF-v2.0" class="anchor"></span>**CSAF-v2.0\]** _Common Security Advisory Framework Version 2.0_. Edited by Langley Rock, Stefan Hagen, and Thomas Schmidt. 18 November 2022. OASIS Standard. <https://docs.oasis-open.org/csaf/csaf/v2.0/os/csaf-v2.0-os.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf/v2.0/csaf-v2.0.html>.

**\[**<span id="csaf-v2.0-errata01" class="anchor"></span>**csaf-v2.0-errata01\]** _Common Security Advisory Framework Version 2.0 Errata 01_. Edited by Langley Rock, Stefan Hagen, and Thomas Schmidt. 26 January 2024. OASIS Approved Errata. <https://docs.oasis-open.org/csaf/csaf/v2.0/errata01/os/csaf-v2.0-errata01-os.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf/v2.0/errata01/csaf-v2.0-errata01.html>.

**\[**<span id="CSAF-v2.1" class="anchor"></span>**CSAF-v2.1\]** _Common Security Advisory Framework Version 2.1_. Edited by Stefan Hagen and Thomas Schmidt. 09 November 2026. OASIS Committee Specification 01. <https://docs.oasis-open.org/csaf/csaf/v2.1/cs01/csaf-v2.1-cs01.html>. Latest stage: <https://docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html>.

## A.2 Informative References<a id='informative-references'></a>

**\[**<span id="CVSS-v4.0" class="anchor"></span>**CVSS-v4.0\]** _Common Vulnerability Scoring System Version 4.0_, FIRST, <https://www.first.org/cvss/v4.0/specification-document>.

**\[**<span id="EPSS" class="anchor"></span>**EPSS\]** _Exploit Prediction Scoring System (EPSS)_, FIRST, <https://www.first.org/epss/>.

**\[**<span id="SPDX-License-Expressions" class="anchor"></span>**SPDX-License-Expressions\]** _SPDX License Expressions_, SPDX Specification, Annex, The Linux Foundation, <https://spdx.github.io/spdx-spec/v3.0.1/annexes/spdx-license-expressions/>.

**\[**<span id="SSVC" class="anchor"></span>**SSVC\]** _Stakeholder-Specific Vulnerability Categorization (SSVC)_, CERT/CC, <https://certcc.github.io/SSVC/>.

**\[**<span id="TLP-v2.0" class="anchor"></span>**TLP-v2.0\]** _Traffic Light Protocol (TLP) Version 2.0_, FIRST, <https://www.first.org/tlp/>.

**\[**<span id="What's-New-v2.0" class="anchor"></span>**What's-New-v2.0\]** _What's New in CSAF Version 2.0_. Edited by Martin Prpic, Stefan Hagen, and Thomas Schmidt. 05 November 2021. OASIS Committee Note 01. <https://docs.oasis-open.org/csaf/whats-new-csaf/v2.0/cn01/whats-new-csaf-v2.0-cn01.html>. Latest stage: <https://docs.oasis-open.org/csaf/whats-new-csaf/v2.0/whats-new-csaf-v2.0.html>.

# Appendix B. Acknowledgments<a id='acknowledgments'></a>

The following individuals have participated in the creation of this document and are gratefully acknowledged:

**CSAF TC Members:**

| First Name        | Last Name | Company |
|:------------------|:----------|:--------|
| (to be completed) |           |         |

# Appendix C. Revision History<a id='revision-history'></a>

Revision tracking is publicly available in the version control system at
<https://github.com/oasis-tcs/csaf/commits/master>.

# Appendix D. Change Tables<a id='change-tables'></a>

The tables in this appendix compare the JSON schemas and the tests of
CSAF 2.0 \[[CSAF-v2.0](#CSAF-v2.0)\] and CSAF 2.1 \[[CSAF-v2.1](#CSAF-v2.1)\] element by element.
An element is named by its path; a definition by `$['$defs']` followed by its name, as in the CSAF 2.1 conformance clauses.
An element defined through a reference to a definition is not repeated below it: the changes of the definition apply.
Titles and descriptions of elements are not compared.

## D.1 CSAF Schema<a id='csaf-schema-changes'></a>

### D.1.1 New Elements<a id='new-csaf-elements'></a>

<a id="tab:new-csaf"></a>
Table 1: Elements new in the CSAF Schema of CSAF 2.1.

| Element | Title or Reference |
|:---|:---|
| `$['$defs'].action_id_t` | Reference token for action instance |
| `$['$defs'].contact_t` | Contact |
| `$['$defs'].contact_t.details` | Contact Details |
| `$['$defs'].contact_t.email` | Email |
| `$['$defs'].contact_t.public_openpgp_key_url` | Public OpenPGP Key URL |
| `$['$defs'].contact_t.url` | Contact URL |
| `$['$defs'].dl_vuln_id_t` | Document-local reference token for vulnerability instance |
| `$['$defs'].entity_group_id_t` | Reference token for entity group instance |
| `$['$defs'].entity_id_t` | Reference token for entity instance |
| `$['$defs'].entity_refs_t` | List of entity references |
| `$['$defs'].entity_refs_t[*]` |  |
| `$['$defs'].extensions_t` | List of extensions |
| `$['$defs'].extensions_t[*]` | see `extension-content schema` |
| `$['$defs'].full_product_name_t.product_identification_helper.purls` | List of PURLs |
| `$['$defs'].full_product_name_t.product_identification_helper.purls[*]` | Package-URL representation |
| `$['$defs'].full_product_name_t.x_extensions` | Product-level Extensions |
| `$['$defs'].notes_t[*].group_ids` | see `$['$defs'].product_groups_t` |
| `$['$defs'].notes_t[*].product_ids` | see `$['$defs'].products_t` |
| `$['$defs'].subpath_t` | Subpath |
| `$['$defs'].subpath_t.category` | Relationship category |
| `$['$defs'].subpath_t.next_product_reference` | Next product reference |
| `$['$schema']` | JSON schema |
| `$.document.distribution.sharing_group` | Sharing Group |
| `$.document.distribution.sharing_group.id` | Sharing Group ID |
| `$.document.distribution.sharing_group.name` | Sharing Group Name |
| `$.document.involvement` | Involvement |
| `$.document.involvement.actions` | List of actions |
| `$.document.involvement.actions[*]` | Action |
| `$.document.involvement.actions[*].acting_entity_refs` | List of acting entities |
| `$.document.involvement.actions[*].action_id` | Action ID |
| `$.document.involvement.actions[*].category` | Action category |
| `$.document.involvement.actions[*].date` | Date of the action |
| `$.document.involvement.actions[*].dl_vuln_ids` | List of document-local vuln IDs |
| `$.document.involvement.actions[*].dl_vuln_ids[*]` | see `$['$defs'].dl_vuln_id_t` |
| `$.document.involvement.actions[*].group_ids` | see `$['$defs'].product_groups_t` |
| `$.document.involvement.actions[*].product_ids` | see `$['$defs'].products_t` |
| `$.document.involvement.actions[*].receiving_entity_refs` | List of receiving entities |
| `$.document.involvement.actions[*].referenced_action_ids` | List of referenced actions |
| `$.document.involvement.actions[*].referenced_action_ids[*]` | see `$['$defs'].action_id_t` |
| `$.document.involvement.actions[*].summary` | Summary of the action |
| `$.document.involvement.actions[*].status` | Action status |
| `$.document.involvement.entities` | List of entities |
| `$.document.involvement.entities[*]` | Entity |
| `$.document.involvement.entities[*].category` | Entity category |
| `$.document.involvement.entities[*].contact` | Contact of the entity |
| `$.document.involvement.entities[*].entity_id` | Entity ID |
| `$.document.involvement.entities[*].name` | Name of the entity |
| `$.document.involvement.entity_groups` | List of entity groups |
| `$.document.involvement.entity_groups[*]` | Entity group |
| `$.document.involvement.entity_groups[*].entity_group_id` | Entity Group ID |
| `$.document.involvement.entity_groups[*].entity_ids` | List of Entity IDs |
| `$.document.involvement.entity_groups[*].entity_ids[*]` | see `$['$defs'].entity_id_t` |
| `$.document.involvement.entity_groups[*].name` | Name of the entity group |
| `$.document.involvement.entity_groups[*].summary` | Summary of the entity group |
| `$.document.license_expression` | License expression |
| `$.document.publisher.contact` | Contact |
| `$.document.x_extensions` | Document-level Extensions |
| `$.product_tree.product_paths` | List of product paths |
| `$.product_tree.product_paths[*]` | Product path |
| `$.product_tree.product_paths[*].beginning_product_reference` | Beginning product reference |
| `$.product_tree.product_paths[*].full_product_name` | see `$['$defs'].full_product_name_t` |
| `$.product_tree.product_paths[*].subpaths` | List of product subpaths |
| `$.product_tree.product_paths[*].subpaths[*]` | see `$['$defs'].subpath_t` |
| `$.vulnerabilities[*].cwes` | List of CWEs |
| `$.vulnerabilities[*].cwes[*]` | CWE |
| `$.vulnerabilities[*].cwes[*].id` | Weakness ID |
| `$.vulnerabilities[*].cwes[*].name` | Weakness name |
| `$.vulnerabilities[*].cwes[*].version` | CWE version |
| `$.vulnerabilities[*].disclosure_date` | Disclosure date |
| `$.vulnerabilities[*].dl_vuln_id` | Document-local Vuln ID |
| `$.vulnerabilities[*].first_known_exploitation_dates` | List of first known exploitation dates |
| `$.vulnerabilities[*].first_known_exploitation_dates[*]` | First known exploitation date |
| `$.vulnerabilities[*].first_known_exploitation_dates[*].date` | Date of the information |
| `$.vulnerabilities[*].first_known_exploitation_dates[*].exploitation_date` | Date of the exploitation |
| `$.vulnerabilities[*].first_known_exploitation_dates[*].group_ids` | see `$['$defs'].product_groups_t` |
| `$.vulnerabilities[*].first_known_exploitation_dates[*].product_ids` | see `$['$defs'].products_t` |
| `$.vulnerabilities[*].ids[*].group_ids` | see `$['$defs'].product_groups_t` |
| `$.vulnerabilities[*].ids[*].product_ids` | see `$['$defs'].products_t` |
| `$.vulnerabilities[*].metrics` | List of metrics |
| `$.vulnerabilities[*].metrics[*]` | metric |
| `$.vulnerabilities[*].metrics[*].content` | Content |
| `$.vulnerabilities[*].metrics[*].content.cvss_v2` | CVSS v2 |
| `$.vulnerabilities[*].metrics[*].content.cvss_v3` | CVSS v3 |
| `$.vulnerabilities[*].metrics[*].content.cvss_v4` | CVSS v4 |
| `$.vulnerabilities[*].metrics[*].content.epss` | EPSS |
| `$.vulnerabilities[*].metrics[*].content.epss.percentile` | Percentile |
| `$.vulnerabilities[*].metrics[*].content.epss.probability` | Probability |
| `$.vulnerabilities[*].metrics[*].content.epss.timestamp` | EPSS timestamp |
| `$.vulnerabilities[*].metrics[*].content.qualitative_severity_rating` | Qualitative Severity Rating |
| `$.vulnerabilities[*].metrics[*].content.ssvc_v2` | SSVC v2 |
| `$.vulnerabilities[*].metrics[*].content.x_extensions` | Metrics-content-level Extensions |
| `$.vulnerabilities[*].metrics[*].products` | see `$['$defs'].products_t` |
| `$.vulnerabilities[*].metrics[*].source` | Source |
| `$.vulnerabilities[*].product_status.unknown` | Unknown |
| `$.vulnerabilities[*].x_extensions` | Vulnerability-level Extensions |
| `$.x_extensions` | Root-level Extensions |


### D.1.2 Changed Elements<a id='changed-csaf-elements'></a>

<a id="tab:changed-csaf"></a>
Table 2: Elements changed in the CSAF Schema from CSAF 2.0 to CSAF 2.1.

| Element | Change |
|:---|:---|
| `$['$defs'].acknowledgments_t[*]` | closed: no additional properties |
| `$['$defs'].branches_t[*]` | closed: no additional properties |
| `$['$defs'].branches_t[*].category` | values added: `platform`; values removed: `legacy` |
| `$['$defs'].full_product_name_t` | closed: no additional properties |
| `$['$defs'].full_product_name_t.product_identification_helper` | closed: no additional properties |
| `$['$defs'].full_product_name_t.product_identification_helper.cpe` | pattern changed |
| `$['$defs'].full_product_name_t.product_identification_helper.hashes` | items unique |
| `$['$defs'].full_product_name_t.product_identification_helper.hashes[*]` | closed: no additional properties |
| `$['$defs'].full_product_name_t.product_identification_helper.hashes[*].file_hashes` | items unique |
| `$['$defs'].full_product_name_t.product_identification_helper.hashes[*].file_hashes[*]` | closed: no additional properties |
| `$['$defs'].full_product_name_t.product_identification_helper.hashes[*].file_hashes[*].algorithm` | pattern added |
| `$['$defs'].full_product_name_t.product_identification_helper.hashes[*].file_hashes[*].value` | pattern changed |
| `$['$defs'].full_product_name_t.product_identification_helper.sbom_urls` | items unique |
| `$['$defs'].full_product_name_t.product_identification_helper.skus` | items unique |
| `$['$defs'].full_product_name_t.product_identification_helper.x_generic_uris` | items unique |
| `$['$defs'].full_product_name_t.product_identification_helper.x_generic_uris[*]` | closed: no additional properties |
| `$['$defs'].notes_t[*]` | closed: no additional properties |
| `$['$defs'].references_t[*]` | closed: no additional properties |
| `$.document` | closed: no additional properties |
| `$.document.aggregate_severity` | closed: no additional properties |
| `$.document.csaf_version` | single value `2.1` (was `2.0`) |
| `$.document.distribution` | closed: no additional properties; minProperties removed (was `1`); now required |
| `$.document.distribution.tlp` | closed: no additional properties; now required |
| `$.document.distribution.tlp.label` | default added: `CLEAR`; values added: `AMBER+STRICT`, `CLEAR`; values removed: `WHITE` |
| `$.document.publisher` | closed: no additional properties |
| `$.document.publisher.category` | values added: `multiplier` |
| `$.document.tracking` | closed: no additional properties |
| `$.document.tracking.generator` | closed: no additional properties |
| `$.document.tracking.generator.engine` | closed: no additional properties |
| `$.document.tracking.revision_history[*]` | closed: no additional properties |
| `$.product_tree` | closed: no additional properties |
| `$.product_tree.product_groups[*]` | closed: no additional properties |
| `$.vulnerabilities[*]` | closed: no additional properties |
| `$.vulnerabilities[*].flags[*]` | closed: no additional properties |
| `$.vulnerabilities[*].ids[*]` | closed: no additional properties |
| `$.vulnerabilities[*].product_status` | closed: no additional properties |
| `$.vulnerabilities[*].remediations[*]` | closed: no additional properties |
| `$.vulnerabilities[*].remediations[*].category` | values added: `fix_planned`, `optional_patch` |
| `$.vulnerabilities[*].remediations[*].restart_required` | closed: no additional properties |
| `$.vulnerabilities[*].threats[*]` | closed: no additional properties |


### D.1.3 Removed Elements<a id='removed-csaf-elements'></a>

<a id="tab:removed-csaf"></a>
Table 3: Elements of the CSAF Schema of CSAF 2.0 removed in CSAF 2.1.

| CSAF 2.0 Element | CSAF 2.1 Successor | Note |
|:---|:---|:---|
| `$['$defs'].full_product_name_t.product_identification_helper.purl` | `$['$defs'].full_product_name_t.product_identification_helper.purls` | The PURL becomes the first item of the list. |
| `$.document.publisher.contact_details` | `$['$defs'].contact_t.details` | The text goes into the contact object; email address and OpenPGP key URL get their own properties. |
| `$.product_tree.relationships` | `$.product_tree.product_paths` | A relationship becomes a product path with one subpath. |
| `$.product_tree.relationships[*]` | `$.product_tree.product_paths[*]` |  |
| `$.product_tree.relationships[*].category` | `$['$defs'].subpath_t.category` |  |
| `$.product_tree.relationships[*].full_product_name` | `$.product_tree.product_paths[*].full_product_name` |  |
| `$.product_tree.relationships[*].product_reference` | `$.product_tree.product_paths[*].beginning_product_reference` |  |
| `$.product_tree.relationships[*].relates_to_product_reference` | `$['$defs'].subpath_t.next_product_reference` |  |
| `$.vulnerabilities[*].cwe` | `$.vulnerabilities[*].cwes` | The single CWE becomes a list of CWEs, each with the version of the CWE specification. |
| `$.vulnerabilities[*].cwe.id` | `$.vulnerabilities[*].cwes[*].id` |  |
| `$.vulnerabilities[*].cwe.name` | `$.vulnerabilities[*].cwes[*].name` |  |
| `$.vulnerabilities[*].involvements` | `$.document.involvement` | Involvements move from each vulnerability to the document, as entities and actions that name the vulnerabilities they concern. |
| `$.vulnerabilities[*].involvements[*]` | `$.document.involvement.actions[*]` |  |
| `$.vulnerabilities[*].involvements[*].date` | `$.document.involvement.actions[*].date` | Required in CSAF 2.1. |
| `$.vulnerabilities[*].involvements[*].party` | `$.document.involvement.entities[*].category` | The party becomes an entity, referenced as acting or receiving entity of the action. |
| `$.vulnerabilities[*].involvements[*].status` | `$.document.involvement.actions[*].status` | Values mapped by table 7 of CSAF 2.1. |
| `$.vulnerabilities[*].involvements[*].summary` | `$.document.involvement.actions[*].summary` |  |
| `$.vulnerabilities[*].release_date` | `$.vulnerabilities[*].disclosure_date` |  |
| `$.vulnerabilities[*].scores` | `$.vulnerabilities[*].metrics` | Metrics hold CVSS, EPSS, SSVC and qualitative severity ratings, each with an optional source. |
| `$.vulnerabilities[*].scores[*]` | `$.vulnerabilities[*].metrics[*]` |  |
| `$.vulnerabilities[*].scores[*].cvss_v2` | `$.vulnerabilities[*].metrics[*].content.cvss_v2` |  |
| `$.vulnerabilities[*].scores[*].cvss_v3` | `$.vulnerabilities[*].metrics[*].content.cvss_v3` |  |
| `$.vulnerabilities[*].scores[*].products` | `$.vulnerabilities[*].metrics[*].products` |  |


## D.2 Provider Metadata Schema<a id='provider-schema-changes'></a>

### D.2.1 New Elements<a id='new-provider-elements'></a>

<a id="tab:new-provider"></a>
Table 4: Elements new in the Provider Metadata Schema of CSAF 2.1.

| Element | Title or Reference |
|:---|:---|
| `$['$schema']` | JSON schema |
| `$.distributions[*].directory` | Directory |
| `$.distributions[*].directory.tlp_label` | TLP label |
| `$.distributions[*].directory.url` | Directory URL |
| `$.distributions[*].rolie.feeds[*].last_updated` | Last updated |
| `$.maintained_from` | Maintained from |
| `$.maintained_until` | Maintained until |


### D.2.2 Changed Elements<a id='changed-provider-elements'></a>

<a id="tab:changed-provider"></a>
Table 5: Elements changed in the Provider Metadata Schema from CSAF 2.0 to CSAF 2.1.

| Element | Change |
|:---|:---|
| `$['$defs'].provider_url_t` | pattern changed |
| `$.distributions[*]` | closed: no additional properties |
| `$.distributions[*].rolie` | closed: no additional properties |
| `$.distributions[*].rolie.feeds[*]` | closed: no additional properties |
| `$.distributions[*].rolie.feeds[*].tlp_label` | refers to `csaf: $.document.distribution.tlp.label`; enum removed (was `AMBER`, `GREEN`, `RED`, `UNLABELED`, `WHITE`); type removed (was `string`) |
| `$.metadata_version` | single value `2.1` (was `2.0`) |
| `$.public_openpgp_keys[*]` | closed: no additional properties |
| `$.public_openpgp_keys[*].fingerprint` | now required |


### D.2.3 Removed Elements<a id='removed-provider-elements'></a>

<a id="tab:removed-provider"></a>
Table 6: Elements of the Provider Metadata Schema of CSAF 2.0 removed in CSAF 2.1.

| CSAF 2.0 Element | CSAF 2.1 Successor | Note |
|:---|:---|:---|
| `$.distributions[*].directory_url` | `$.distributions[*].directory.url` | A directory distribution is an object with the URL and an optional TLP label. |


## D.3 Aggregator Schema<a id='aggregator-schema-changes'></a>

### D.3.1 New Elements<a id='new-aggregator-elements'></a>

<a id="tab:new-aggregator"></a>
Table 7: Elements new in the Aggregator Schema of CSAF 2.1.

| Element | Title or Reference |
|:---|:---|
| `$['$schema']` | JSON schema |
| `$.maintained_from` | Maintained from |
| `$.maintained_until` | Maintained until |


### D.3.2 Changed Elements<a id='changed-aggregator-elements'></a>

<a id="tab:changed-aggregator"></a>
Table 8: Elements changed in the Aggregator Schema from CSAF 2.0 to CSAF 2.1.

| Element | Change |
|:---|:---|
| `$['$defs'].aggregator_url_t` | pattern changed |
| `$['$defs'].metadata_t` | closed: no additional properties |
| `$['$defs'].metadata_t.role` | now required |
| `$.aggregator` | closed: no additional properties |
| `$.aggregator_version` | single value `2.1` (was `2.0`) |
| `$.csaf_providers[*]` | closed: no additional properties |
| `$.csaf_publishers[*]` | closed: no additional properties |
| `$.csaf_publishers[*].mirrors` | now required |


### D.3.3 Removed Elements<a id='removed-aggregator-elements'></a>

None.

## D.4 Tests<a id='test-changes'></a>

### D.4.1 Renamed Tests<a id='renamed-tests'></a>

<a id="tab:renamed-tests"></a>
Table 9: Tests of CSAF 2.0 with a new title in CSAF 2.1.

| Test | CSAF 2.0 Title | CSAF 2.1 Title |
|:---|:---|:---|
| 6.1.24 | Multiple Definition in Involvements | Multiple Definition in Actions |
| 6.2.3 | Missing Score | Missing Metric |
| 6.2.7 | Missing Date in Involvements | Missing Date of the Action (Obsolete) |
| 6.2.10 | Missing TLP label | Missing TLP Label (Obsolete) |


### D.4.2 New Tests<a id='new-tests'></a>

<a id="tab:new-tests"></a>
Table 10: Tests new in CSAF 2.1.

| Test | Kind | Title |
|:---|:---|:---|
| 6.1.27.12 | mandatory | Affected Products |
| 6.1.27.13 | mandatory | Corresponding Affected Products |
| 6.1.27.14 | mandatory | Document Notes |
| 6.1.27.15 | mandatory | Product Tree |
| 6.1.27.16 | mandatory | Revision History |
| 6.1.27.17 | mandatory | Reasoning for Withdrawal |
| 6.1.27.18 | mandatory | Reasoning for Supersession |
| 6.1.27.19 | mandatory | Reference to Superseding Document |
| 6.1.27.20 | mandatory | Vulnerability Notes |
| 6.1.34 | mandatory | Branches Recursion Depth |
| 6.1.35 | mandatory | Contradicting Remediations |
| 6.1.36 | mandatory | Contradicting Product Status Remediation Combination |
| 6.1.37 | mandatory | Date and Time |
| 6.1.38 | mandatory | Non-Public Sharing Group with Max UUID |
| 6.1.39 | mandatory | Public Sharing Group with No Max UUID |
| 6.1.40 | mandatory | Invalid Sharing Group Name |
| 6.1.41 | mandatory | Missing Sharing Group Name |
| 6.1.42 | mandatory | PURL Qualifiers |
| 6.1.43 | mandatory | Use of Multiple Stars in Model Number |
| 6.1.44 | mandatory | Use of Multiple Stars in Serial Number |
| 6.1.45 | mandatory | Inconsistent Disclosure Date |
| 6.1.46 | mandatory | Invalid SSVC |
| 6.1.47 | mandatory | Inconsistent SSVC Target IDs |
| 6.1.48 | mandatory | SSVC Decision Points |
| 6.1.49 | mandatory | Inconsistent SSVC Timestamp |
| 6.1.50 | mandatory | Product Version Range Rules |
| 6.1.51 | mandatory | Inconsistent EPSS Timestamp |
| 6.1.52 | mandatory | Inconsistent First Known Exploitation Dates |
| 6.1.53 | mandatory | Inconsistent Exploitation Date |
| 6.1.54 | mandatory | License Expression |
| 6.1.55 | mandatory | License Text |
| 6.1.56 | mandatory | Use of CVSS and Qualitative Severity Rating |
| 6.1.57 | mandatory | Stacked Branch Categories |
| 6.1.58 | mandatory | Use of `product_version` in one Path with `product_version_range` |
| 6.1.59 | mandatory | Single Version as Product Version Range |
| 6.1.60 | mandatory | Extension Tests |
| 6.1.60.1 | mandatory | Content Schema |
| 6.1.60.2 | mandatory | Extension Schema |
| 6.1.60.3 | mandatory | Extension Metadata |
| 6.1.61 | mandatory | Use of Multiple Stars in SKU |
| 6.1.62 | mandatory | Inconsistent Discovery Date |
| 6.1.63 | mandatory | Inconsistent Hash Value Length |
| 6.1.64 | mandatory | Involvement Tests |
| 6.1.64.1 | mandatory | Missing Receiving Entity Refs |
| 6.1.64.2 | mandatory | Contradicting Definition in Actions |
| 6.1.64.3 | mandatory | Missing Recipient on Attempt |
| 6.1.64.4 | mandatory | Actor and Recipient |
| 6.1.64.5 | mandatory | Missing Definition of Entity ID |
| 6.1.64.6 | mandatory | Multiple Definition of Entity ID |
| 6.1.64.7 | mandatory | Missing Definition of Entity Group ID |
| 6.1.64.8 | mandatory | Multiple Definition of Entity Group ID |
| 6.1.64.9 | mandatory | Missing Definition of Action ID |
| 6.1.64.10 | mandatory | Multiple Definition of Action ID |
| 6.1.64.11 | mandatory | Circular Reference of Action ID |
| 6.1.64.12 | mandatory | Confirmation from Unmentioned Entity |
| 6.1.64.13 | mandatory | Missing Referenced Action IDs |
| 6.1.65 | mandatory | Document-local Vuln ID Tests |
| 6.1.65.1 | mandatory | Missing Definition of Document-local Vuln ID |
| 6.1.65.2 | mandatory | Multiple Definition of Document-local Vuln ID |
| 6.1.66 | mandatory | Non-Draft Initial Release Date |
| 6.2.21 | recommended | Same Timestamps in Revision History |
| 6.2.22 | recommended | Document Tracking ID in Title |
| 6.2.23 | recommended | Usage of Deprecated CWE |
| 6.2.24 | recommended | Usage of Non-Latest CWE Version |
| 6.2.25 | recommended | Usage of CWE Not Allowed for Vulnerability Mapping |
| 6.2.26 | recommended | Usage of CWE Allowed with Review for Vulnerability Mapping |
| 6.2.27 | recommended | Discouraged Product Status Remediation Combination |
| 6.2.28 | recommended | Usage of Max UUID |
| 6.2.29 | recommended | Usage of Nil UUID |
| 6.2.30 | recommended | Usage of Sharing Group on TLP:CLEAR |
| 6.2.31 | recommended | Hardware and Software |
| 6.2.32 | recommended | Use of Same Product Identification Helper for Different Products |
| 6.2.33 | recommended | Disclosure Date Newer than Revision History |
| 6.2.34 | recommended | Usage of Unknown SSVC Decision Point Base Namespace |
| 6.2.35 | recommended | Usage of Unregistered SSVC Decision Point Base Namespace in TLP:CLEAR Document |
| 6.2.36 | recommended | Usage of SSVC Decision Point Namespace with Extension in TLP:CLEAR Document |
| 6.2.37 | recommended | Usage of Unknown SSVC Decision Point Namespace without Resource |
| 6.2.38 | recommended | Usage of Deprecated Profile |
| 6.2.39 | recommended | Profile Tests |
| 6.2.39.1 | recommended | Missing Fixed Product |
| 6.2.39.2 | recommended | Language Specific Reasoning for Withdrawal |
| 6.2.39.3 | recommended | Language Specific Reasoning for Supersession |
| 6.2.39.4 | recommended | Language Specific Superseding Document |
| 6.2.39.5 | recommended | Extension in Superseded or Withdrawn Document |
| 6.2.39.6 | recommended | Language Specific Vulnerability Notes |
| 6.2.39.7 | recommended | Document Acknowledgments |
| 6.2.39.8 | recommended | Aggregate Severity |
| 6.2.39.9 | recommended | TLP-Label for Vulnerability Report |
| 6.2.39.10 | recommended | Vulnerability Metrics |
| 6.2.39.11 | recommended | Vulnerability References |
| 6.2.39.12 | recommended | Vulnerability Threats |
| 6.2.39.13 | recommended | Vulnerability Title |
| 6.2.40 | recommended | Product Description without Product Reference |
| 6.2.41 | recommended | Old EPSS Timestamp |
| 6.2.42 | recommended | Inconsistent Product Identification Helper |
| 6.2.43 | recommended | Missing License Expression |
| 6.2.44 | recommended | Deprecated License Identifier |
| 6.2.45 | recommended | Non-Existing License Identifier |
| 6.2.46 | recommended | Language Specific License Text |
| 6.2.47 | recommended | Use of Qualitative Severity Rating by Issuing Party |
| 6.2.48 | recommended | Misuse at Vendor Name |
| 6.2.49 | recommended | Upper Open Ended Product Version Range |
| 6.2.50 | recommended | Overlapping Product Version Range |
| 6.2.50.1 | recommended | Overlapping Product Version Range with VERS in Contradicting Product Status Group |
| 6.2.50.2 | recommended | Overlapping Product Version Range with vls in Contradicting Product Status Group |
| 6.2.50.3 | recommended | Overlapping Product Version Range with Product Version in Contradicting Product Status Group |
| 6.2.51 | recommended | Unknown VERS Type |
| 6.2.52 | recommended | Unknown Hash Algorithm |
| 6.2.53 | recommended | Matching Text for Registered ID System |
| 6.2.54 | recommended | Extension Tests |
| 6.2.54.1 | recommended | Registered Extension |
| 6.2.54.2 | recommended | Official Extension |
| 6.2.54.3 | recommended | Critical Extension |
| 6.2.54.4 | recommended | Usage of Experimental Extension in TLP:CLEAR Document |
| 6.2.55 | recommended | Public OpenPGP Key URL |
| 6.2.56 | recommended | Involvement Tests |
| 6.2.56.1 | recommended | Confirmation before Action |
| 6.2.56.2 | recommended | Unused Definition of Entity Group ID without Summary |
| 6.2.56.3 | recommended | Unused Definition of Entity ID |
| 6.2.56.4 | recommended | Explicit Reference to all Vulnerabilities |
| 6.2.56.5 | recommended | Inconsistent Future Action Date |
| 6.2.57 | recommended | Unused Definition of Document-local Vuln ID |
| 6.3.12 | informative | Missing CVSS v4.0 |
| 6.3.13 | informative | Usage of Non-Latest SSVC Decision Point Version |
| 6.3.14 | informative | Usage of Unregistered SSVC Decision Point Base Namespace in Non-TLP:CLEAR Document |
| 6.3.15 | informative | Usage of SSVC Decision Point Namespace with Extension in Non-TLP:CLEAR Document |
| 6.3.16 | informative | Grammar Check |
| 6.3.17 | informative | Use of Unregistered License |
| 6.3.18 | informative | Use of Qualitative Severity Rating |
| 6.3.19 | informative | Overlapping Product Version Range |
| 6.3.19.1 | informative | Overlapping Product Version Range with VERS in Same Product Status Group |
| 6.3.19.2 | informative | Overlapping Product Version Range with vls in Same Product Status Group |
| 6.3.19.3 | informative | Overlapping Product Version Range with Product Version in Same Product Status Group |
| 6.3.19.4 | informative | Overlapping Product Version Range with Product Version Range in Branch |
| 6.3.19.5 | informative | Overlapping Product Version Range with Product Version in Branch |
| 6.3.20 | informative | Use of Unregistered ID System |
| 6.3.21 | informative | Extension Tests |
| 6.3.21.1 | informative | Extension Category Essential |
| 6.3.21.2 | informative | Usage of Experimental Extension in Non-TLP:CLEAR Document |
| 6.3.21.3 | informative | Usage of Extension at Document Level |
| 6.3.21.4 | informative | Usage of Extension in Product Tree Branch Path |
| 6.3.21.5 | informative | Usage of Extension in Product Tree Full Product Names Path |
| 6.3.21.6 | informative | Usage of Extension in Product Tree Product Paths Path |
| 6.3.21.7 | informative | Usage of Extension in Vulnerabilities Metrics Path |
| 6.3.21.8 | informative | Usage of Extension at Vulnerabilities Level |
| 6.3.21.9 | informative | Usage of Extension at Root Level |
| 6.3.22 | informative | Nested Product Path |
| 6.3.23 | informative | Profile Tests |
| 6.3.23.1 | informative | Involvement |
| 6.3.23.2 | informative | Disclosure Date |
| 6.3.24 | informative | Public OpenPGP Key URL User ID |
| 6.3.25 | informative | Non-Latest SSVC Decision Point Version at Validation Time |
| 6.3.26 | informative | Involvement Tests |
| 6.3.26.1 | informative | Vulnerability Not Covered by Involvement |
| 6.3.26.2 | informative | Unused Definition of Entity Group ID |
| 6.3.26.3 | informative | Multiple Use of Same Entity Group Name |
| 6.3.26.4 | informative | Multiple Use of Same Entity Name |

