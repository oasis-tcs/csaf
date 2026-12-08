## Test and Preset Listings

The listing of tests is a JSON array of SARIF `reportingDescriptor` objects (3.49 of [cite](#SARIF-v2.1.0)),
the same objects that describe the tests in a validation result (section [sec](#mapping-of-test-results)):
`id` is the test identifier (section [sec](#test-and-preset-identifiers)), `name` and `shortDescription` name the test,
and `defaultConfiguration.level` gives the level of a failure.
A client needs only one model for tests, whether it reads a listing or a result.

The listing of presets is a JSON array of objects with these members:

- `name`: the name of the preset, as in section 6.4 of [cite](#CSAF-v2.1);
- `description` (optional): what the preset is for;
- `tests`: the identifiers of the tests in the preset.

The listing of the tests of one preset has the same form as the listing of all tests.

*Example 1:*

```json
[
  {
    "name": "basic",
    "description": "The JSON schema check and all mandatory tests.",
    "tests": ["schema", "6.1.1", "6.1.2", "6.1.3"]
  }
]
```

The example is shortened: the preset `basic` contains all mandatory tests.
