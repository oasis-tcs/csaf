## Mapping of Test Results

The following table maps the concepts of a CSAF validation to SARIF objects and properties.
All SARIF section numbers refer to [cite](#SARIF-v2.1.0).

| CSAF validation                                                                        | SARIF                                                                                                                                                 |
|:---------------------------------------------------------------------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------|
| the CSAF validator                                                                     | `run.tool.driver` with `name`, `version`, and `informationUri` (3.19)                                                                                 |
| the CSAF version the document was validated against                                    | `run.properties.csafVersion` (3.8), for example `"2.1"`                                                                                               |
| a selected test the validator implements                                               | an element of `run.tool.driver.rules` (3.49): `id`, `name`, `shortDescription`, `defaultConfiguration.level`, also when the test did not run          |
| the validated CSAF document                                                            | an element of `run.artifacts` (3.24) with its `location` and, where known, its `hashes`                                                               |
| a finding of a failed test                                                             | a `result` (3.27) with `kind` `fail`, the `level` of the test, `ruleId`, `message`, and `locations`                                                   |
| a test that passed                                                                     | a `result` with `kind` `pass` and `level` `none`                                                                                                      |
| a test that does not apply to the document                                             | a `result` with `kind` `notApplicable` and `level` `none`                                                                                             |
| a test that could not reach a decision                                                 | a `result` with `kind` `open` and `level` `none`                                                                                                      |
| a selected test that failed inside the validator                                       | a `result` with `kind` `open`, and a notification in `invocation.toolExecutionNotifications` (3.20.21) whose `associatedRule` (3.58.3) names the test |
| a selected test the validator skipped, for example after it stopped at the first error | no `result`                                                                                                                                           |
| test result elevation                                                                  | `invocation.ruleConfigurationOverrides` (3.20.5), and the elevated `level` on each result                                                             |
| a requested test or preset the validator lacks                                         | a notification in `invocation.toolConfigurationNotifications` (3.20.22); for a test, its `associatedRule` holds the `id` alone (3.52.1)               |
| a failure of the validator itself                                                      | a notification in `invocation.toolExecutionNotifications` (3.20.21)                                                                                   |

### Levels

CSAF 2.1 says how a program handles a test failure: as an error for a mandatory test,
as a warning for a recommended test, and as information for an informative test
(sections 6.1, 6.2, and 6.3 of [cite](#CSAF-v2.1)).
These map to the SARIF `level` values (3.27.10) as follows:

| Test failure handled as | SARIF `level` | Set as `defaultConfiguration.level` of    |
|:------------------------|:--------------|:------------------------------------------|
| error                   | `error`       | mandatory tests and the JSON schema check |
| warning                 | `warning`     | recommended tests                         |
| information             | `note`        | informative tests                         |

SARIF allows a `level` other than `none` only on results whose `kind` is `fail` (3.27.9, 3.27.10).
Results of passed, not applicable, and undecided tests therefore have the `level` `none`.

### Locations

A finding points into the CSAF document by a JSON Pointer [cite](#RFC6901),
which CSAF validators already give as the instance path of a finding.
The JSON Pointer is the `fullyQualifiedName` of a logical location (3.33),
as SARIF itself shows for JSON documents in the examples of 3.33.7.
The `kind` of that logical location is one of the values SARIF suggests for JSON documents:
`object`, `array`, `property`, or `value`.
A physical location (3.29) names the document through its `artifactLocation`.
Line and column regions are optional:
the same document can be serialized in many ways, while the JSON Pointer stays the same.

### Results without Findings

A validator should report a result for each test it ran, also when the test found nothing:
a consumer can then tell a test that passed from a test that was not run.
The `message` of such a result, which SARIF requires (3.27.11), names the test and its outcome.

A test that does not apply to a document, for example a test of a profile the document does not follow,
gives a result with `kind` `notApplicable` (3.27.9).
A test that could not reach a decision, for example because a resource it needs could not be retrieved,
or because the data it tests could not be read due to another failure,
gives a result with `kind` `open`.

### Test Result Elevation

Test result elevation (section 6.5 of [cite](#CSAF-v2.1)) changes the level at which test failures are reported.
In SARIF this is a configuration override:
for each elevated test, `invocation.ruleConfigurationOverrides` holds a `configurationOverride` (3.51)
whose `descriptor` names the test and whose `configuration.level` is the elevated level.
Each result of an elevated test carries the elevated `level`.

### Tests and Presets the Validator Lacks

A request may name a test or a preset that the validator does not implement.
This should never pass unnoticed: a smaller set of tests than requested can make an invalid document look valid.
A validator reacts in one of two ways:

- It reports the missing test or preset and runs the tests it can.
  The report is a notification in `invocation.toolConfigurationNotifications` with the `level` `warning`;
  SARIF gives this very case as an example (3.20.22, example 1).
  For a test, the `associatedRule` of the notification holds the `id` of the test alone,
  the form SARIF gives a reference to a rule without a descriptor (3.52.1);
  the test is not an element of `run.tool.driver.rules`.
  This also serves CSAF 2.1, which asks a CSAF Basic Validator to issue a warning if a "not implemented warning" occurs,
  as the validation status might not be correct (section 9.1.14 of [cite](#CSAF-v2.1)).
- It refuses the request before validating:
  a command line tool exits with the status `2` (section [sec](#exit-status)),
  and a validation service answers with the status `400` (section [sec](#responses)).

Reporting keeps a request portable across validators that implement different sets of tests;
refusing catches a typing error in a test name before any result exists.

Problems of the validator itself, such as an internal error in a test, are notifications in `invocation.toolExecutionNotifications`.
A notification with the `level` `error` in either list means that the run failed (3.20.21, 3.20.22).

### Overall Validation Status

CSAF validators determine the overall validation status after the test result elevation (section 6.5 of [cite](#CSAF-v2.1)).
A valid CSAF document passes the check against the JSON schema and does not fail any mandatory test
(section 9.1.1 of [cite](#CSAF-v2.1)): it passes the tests of the preset `basic` (section 6.4 of [cite](#CSAF-v2.1)).
"Valid" keeps this meaning here.
A run that executed only some of these tests cannot show a document valid, even when every test it executed passed.

The tests that can make a document invalid are the selected tests whose failure is handled as an error:
the JSON schema check, the mandatory tests, and any test elevated to `error`.
A run names its selected tests in `run.tool.driver.rules`, whether they ran or not,
except a test the validator lacks, which only a notification names (section [sec](#tests-and-presets-the-validator-lacks));
the level of each is its `defaultConfiguration.level`, unless `invocation.ruleConfigurationOverrides` changes it.
In a SARIF run, the overall validation status of the CSAF document is:

1. invalid, if the run has at least one result with `kind` `fail` and `level` `error`,
   whether or not the run executed all tests;
2. valid, if it is not invalid, `invocation.executionSuccessful` is `true`,
   the run names every test of the preset `basic` of the CSAF version of the document and every selected test elevated to `error`,
   and each of these tests has a result with `kind` `pass` or `notApplicable`;
3. undetermined, otherwise: the run lacks a test of the preset `basic`,
   at least one of the tests of rule 2 has a result with `kind` `open` or no result at all,
   or the validator did not execute successfully.

A conclusive failure decides: a document with a result of rule 1 is invalid,
also when other tests remain open, were not selected, or the validator failed later in the run.
A positive status needs every test of the preset `basic`, and every test elevated to `error`, to have reached a decision.
A validator that lacks a mandatory test therefore gives no valid document,
as section 9.1.14 of [cite](#CSAF-v2.1) foresees with its "not implemented warning".

Whether the selected tests passed is a separate question, which the results answer test by test.
A run of other tests only, for example of the preset `recommended` in a pipeline that checks data quality,
gives an invalid document if one of its tests fails at the level `error` (for example after the elevation `warning-as-error`),
and an undetermined one otherwise.

The property `invocation.executionSuccessful` keeps its SARIF meaning:
whether the tool succeeded (3.20.14), not whether the document is valid.
A validator that finds errors in a document has still executed successfully.
A consumer combines the two by the rules above:
a failed run still proves a document invalid by a result of rule 1,
but it cannot show it valid, as it may have stopped before it named or ran every test of rule 2;
its notifications in `invocation.toolExecutionNotifications` say what went wrong.

Counts of passed, failed, and skipped tests, and of errors, warnings, and notes,
can be derived from the results and are therefore not repeated in the log.

> Editor's note: open for the TC:
> whether a run should also state the overall validation status explicitly (for example in a property bag),
> including "undetermined", which rule 3 now also gives for a run in which no test was executed;
> and whether results without findings should be required or optional:
> rule 3 treats a missing result of a test that decides the status like an open one,
> so a validator that omits such results can never give a valid document.
