## SARIF as Result Format

A CSAF validator should be able to give its validation result as a SARIF log [cite](#SARIF-v2.1.0),
with the media type `application/sarif+json` where a media type is needed.

A validation is an analysis: a tool runs a set of rules (the tests) on an artifact (the CSAF document) and reports what it found.
SARIF is the OASIS Standard for exchanging the results of such analyses, and reusing it has several benefits:

- Editors, code hosting platforms, and result management systems already display SARIF logs,
  so a CSAF author sees the findings of any validator in the tools already in use.
- SARIF lists findings flat, each with its own severity, which the tool vendors in the discussion preferred:
  producers append findings as they arise, and consumers filter and group them as their use case needs.
- SARIF already has the concepts a validation result needs beyond the findings:
  the rules that were run, results of tests that passed or did not apply,
  configuration changes such as test result elevation, and problems of the tool itself.
- The CSAF TC does not have to define, version, and maintain a result format of its own.

A SARIF log holds runs, and a run is one execution of one tool.
A validation of one CSAF document should give one run,
so that the configuration of the validation and the overall result (section [sec](#overall-validation-status)) belong to exactly one document.
A validator that validates several documents in one invocation gives one run per document in the same log.

> Editor's note: this draft uses SARIF Version 2.1.0 Plus Errata 01, the current OASIS Standard.
> The TC may move to SARIF Version 2.2 once it is approved; the mapping below uses no property that SARIF 2.2 removes.
