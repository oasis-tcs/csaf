## Test and Preset Identifiers

The `id` of a rule and the `ruleId` of a result name the test.
For the tests of CSAF that is the number of the section that defines the test, for example `6.1.1` or `6.1.27.1`.
Identifiers are not limited to three numbers, and not to numbers at all:

- Tests of the standard have three or four numbers (for example `6.1.27.1` for a profile test of [cite](#CSAF-v2.1)).
- The check against the JSON schema has the identifier `schema`, the name of the preset that consists of it (section 6.4 of [cite](#CSAF-v2.1)).
- A CSAF Additional Test has a name starting with `AdditionalTest_` (section 9.1.27 of [cite](#CSAF-v2.1)).
- A CSAF Extension Overlay Test and a CSAF Extension Additional Test have names starting with
  `Extension_Overlay_Test_` and `Extension_Additional_Test_` (sections 9.1.30 and 9.1.31 of [cite](#CSAF-v2.1)).

The `name` of a rule is an identifier understandable to an end user (3.49.7 of [cite](#SARIF-v2.1.0)),
and its `shortDescription` is the title of the test (for example "Missing Definition of Product ID").
The `name` is the kebab-case slug of that title (for example `missing-definition-of-product-id`):
the title in lower case, with every run of characters other than letters and digits replaced by one hyphen-minus,
and no hyphen-minus at the start or the end.

Test identifiers belong to a version of CSAF: the same section number can name different tests in CSAF 2.0 and CSAF 2.1.
A run therefore states the CSAF version against which the document was validated,
as the property `csafVersion` in the property bag of the run (`run.properties`, 3.8 of [cite](#SARIF-v2.1.0)),
for example `"2.1"`.
When the version was chosen automatically, the property holds the version chosen.

Presets are named as in section 6.4 of [cite](#CSAF-v2.1):
the official presets (for example `mandatory`, `basic`, `full`, `external-request-free`),
and presets with the prefixes `x_`, `org_`, or `csaf_`.
Presets are sets, and `+` combines them as their union.

> Editor's note: open for the TC:
> where a run states the requested presets and tests
> (for example in `run.properties`, in `invocation.arguments`, or as a tool component that holds the tests of one CSAF version);
> and how a validator names CSAF 2.0 tests that CSAF 2.1 renamed or renumbered.
