# Validation Result

This section recommends a common format for the results of a CSAF validator.
The same format serves command line tools (as their machine-readable output), libraries (as the serialization of their result objects),
and validation services (as the body of the response to a validation request).

The recommendations grew from the discussion in issue 1231 of the CSAF TC.
That discussion started from result structures designed for CSAF
(a list of test results, each with its status and its findings, plus counts of errors, warnings, and infos),
compared one array per severity with one flat list of findings that each carry their severity,
and arrived at an existing interchange format for analysis results: SARIF [cite](#SARIF-v2.1.0).
