# Appendix D. Change Tables

The tables in this appendix compare the JSON schemas and the tests of
CSAF 2.0 [cite](#CSAF-v2.0) and CSAF 2.1 [cite](#CSAF-v2.1) element by element.
An element is named by its path; a definition by `$['$defs']` followed by its name, as in the CSAF 2.1 conformance clauses.
An element defined through a reference to a definition is not repeated below it: the changes of the definition apply.
Titles and descriptions of elements are not compared.

## D.1 CSAF Schema{#csaf-schema-changes}

### D.1.1 New Elements{#new-csaf-elements}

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

Table: Elements new in the CSAF Schema of CSAF 2.1.{#tab:new-csaf}

### D.1.2 Changed Elements{#changed-csaf-elements}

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

Table: Elements changed in the CSAF Schema from CSAF 2.0 to CSAF 2.1.{#tab:changed-csaf}

### D.1.3 Removed Elements{#removed-csaf-elements}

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

Table: Elements of the CSAF Schema of CSAF 2.0 removed in CSAF 2.1.{#tab:removed-csaf}

## D.2 Provider Metadata Schema{#provider-schema-changes}

### D.2.1 New Elements{#new-provider-elements}

| Element | Title or Reference |
|:---|:---|
| `$['$schema']` | JSON schema |
| `$.distributions[*].directory` | Directory |
| `$.distributions[*].directory.tlp_label` | TLP label |
| `$.distributions[*].directory.url` | Directory URL |
| `$.distributions[*].rolie.feeds[*].last_updated` | Last updated |
| `$.maintained_from` | Maintained from |
| `$.maintained_until` | Maintained until |

Table: Elements new in the Provider Metadata Schema of CSAF 2.1.{#tab:new-provider}

### D.2.2 Changed Elements{#changed-provider-elements}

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

Table: Elements changed in the Provider Metadata Schema from CSAF 2.0 to CSAF 2.1.{#tab:changed-provider}

### D.2.3 Removed Elements{#removed-provider-elements}

| CSAF 2.0 Element | CSAF 2.1 Successor | Note |
|:---|:---|:---|
| `$.distributions[*].directory_url` | `$.distributions[*].directory.url` | A directory distribution is an object with the URL and an optional TLP label. |

Table: Elements of the Provider Metadata Schema of CSAF 2.0 removed in CSAF 2.1.{#tab:removed-provider}

## D.3 Aggregator Schema{#aggregator-schema-changes}

### D.3.1 New Elements{#new-aggregator-elements}

| Element | Title or Reference |
|:---|:---|
| `$['$schema']` | JSON schema |
| `$.maintained_from` | Maintained from |
| `$.maintained_until` | Maintained until |

Table: Elements new in the Aggregator Schema of CSAF 2.1.{#tab:new-aggregator}

### D.3.2 Changed Elements{#changed-aggregator-elements}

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

Table: Elements changed in the Aggregator Schema from CSAF 2.0 to CSAF 2.1.{#tab:changed-aggregator}

### D.3.3 Removed Elements{#removed-aggregator-elements}

None.

## D.4 Tests{#test-changes}

### D.4.1 Renamed Tests{#renamed-tests}

| Test | CSAF 2.0 Title | CSAF 2.1 Title |
|:---|:---|:---|
| 6.1.24 | Multiple Definition in Involvements | Multiple Definition in Actions |
| 6.2.3 | Missing Score | Missing Metric |
| 6.2.7 | Missing Date in Involvements | Missing Date of the Action (Obsolete) |
| 6.2.10 | Missing TLP label | Missing TLP Label (Obsolete) |

Table: Tests of CSAF 2.0 with a new title in CSAF 2.1.{#tab:renamed-tests}

### D.4.2 New Tests{#new-tests}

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

Table: Tests new in CSAF 2.1.{#tab:new-tests}
