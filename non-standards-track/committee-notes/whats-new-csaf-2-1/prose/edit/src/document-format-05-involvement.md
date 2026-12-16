## Involvement{#involvement}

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
