## Test Presets and Test Result Elevation{#test-presets-and-elevation}

CSAF 2.1 names sets of tests as **test presets** (section 6.4 of CSAF 2.1):

- `mandatory`, `recommended`, and `informative` follow the three groups;
- `schema`, `basic`, `extended`, `full`, and `additional` follow the validator conformance targets;
- further presets, such as `external-request-free`, `consistent-date-times`, `ssvc`, and `extensions`, select tests by purpose.

Names of presets not defined by the specification start with `x_` (validator specific) or `org_` (defined by an organization).

**Test result elevation** (section 6.5 of CSAF 2.1) turns warnings or information into errors, or information into warnings,
for all or selected tests, before the validator determines the overall result.
This lets an issuing party enforce recommended tests, for example in a build pipeline.

The validator conformance targets are defined through these presets, and a basic validator now also checks formats.
