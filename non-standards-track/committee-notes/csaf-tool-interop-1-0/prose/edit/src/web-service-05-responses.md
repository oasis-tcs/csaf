## Responses

A validation that ran answers with the status `200` (OK) and the validation result as a SARIF log
(`application/sarif+json`, section [sec](#validation-result)), also when the document is invalid:
the request succeeded, and the result says what the tests found.

A request the service cannot validate gets an error status with a problem detail [cite](#RFC9457) as body
(`application/problem+json`):

| Status                         | When                                                                                                                                        |
|:-------------------------------|:--------------------------------------------------------------------------------------------------------------------------------------------|
| `400` (Bad Request)            | the body is not JSON, a query parameter has a value the interface does not allow, or the request names a test or preset the service refuses |
| `404` (Not Found)              | a listing names a CSAF version or a preset the service does not support                                                                     |
| `413` (Content Too Large)      | the document is larger than the service accepts                                                                                             |
| `415` (Unsupported Media Type) | the body has a media type other than `application/json`                                                                                     |
| `422` (Unprocessable Content)  | the CSAF version is `auto` and the document declares no CSAF version or one the service does not support                                    |

A body that is JSON but not a valid CSAF document is not an error of the request:
the schema check finds it, and the result reports it (section [sec](#mapping-of-test-results)).

A test or a preset that the validation request names but the service does not implement never passes unnoticed:
the service either runs the other tests and reports the missing ones as notifications in the result,
or rejects the request with the status `400` (section [sec](#tests-and-presets-the-validator-lacks)).

> Editor's note: open for the TC: whether to recommend one of the two reactions to tests and presets a validator lacks,
> and the `type` URIs of the problem details.
