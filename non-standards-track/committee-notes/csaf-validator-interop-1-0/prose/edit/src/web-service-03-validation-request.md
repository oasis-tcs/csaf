## Validation Request

The body of a validation request is the CSAF document, as is, with the media type `application/json`.
Everything else is given in query parameters, so that the body need not be wrapped or changed.

| Parameter      | Repeatable | Description                                                                                        |
|:---------------|:-----------|:---------------------------------------------------------------------------------------------------|
| `csaf-version` | no         | The CSAF version to validate against: `auto` (the default) or a version such as `2.0` or `2.1`     |
| `preset`       | yes        | A preset whose tests are to run                                                                    |
| `test`         | yes        | A test that is to run                                                                              |
| `exclude-test` | yes        | A test that is not to run, even if a preset includes it                                            |
| `elevation`    | yes        | An option of test result elevation (section 6.5 of [cite](#CSAF-v2.1)), such as `warning-as-error` |

The tests to run are the union of the tests of all given presets and all given tests, without the excluded tests;
each test runs once, however often it is named.
Without `preset` and `test`, the service runs the preset `basic`.

*Example 1:*

```http
POST /api/v1/validations?preset=basic&test=6.2.14&exclude-test=6.1.27.1&elevation=warning-as-error HTTP/1.1
Host: validator.example.com
Content-Type: application/json
Accept: application/sarif+json
```

An elevation option without further parameters applies to all executed tests (section 6.5 of [cite](#CSAF-v2.1)).

> Editor's note: open for the TC: how a request limits an elevation option to some tests,
> and whether the default without `preset` and `test` is `basic` or the largest preset the service supports.
