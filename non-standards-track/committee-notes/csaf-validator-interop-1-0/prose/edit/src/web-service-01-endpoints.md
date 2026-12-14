## Endpoints

A validation service offers the following endpoints below a base URL of its choice.
The base URL should include the major version of this interface (for example `https://validator.example.com/api/v1`),
so that a later version can be offered next to it.

| Method | Path                                          | Description                                               |
|:-------|:----------------------------------------------|:----------------------------------------------------------|
| `GET`  | `/csaf/{csaf-version}/tests`                  | Lists the tests the service implements for a CSAF version |
| `GET`  | `/csaf/{csaf-version}/presets`                | Lists the presets the service supports for a CSAF version |
| `GET`  | `/csaf/{csaf-version}/presets/{preset}/tests` | Lists the tests of one preset                             |
| `POST` | `/validations`                                | Validates the CSAF document in the request body           |

The listings name the CSAF version in the path, as tests and presets belong to a version of CSAF:
a path names exactly one catalog, and an unknown version or preset gives the status `404` (Not Found).
The validation endpoint takes the CSAF version as a query parameter instead,
because it also accepts the value `auto`, which depends on the document in the body (section [sec](#csaf-version-selection)).

The validation endpoint names a resource, not an action:
a client submits a document for validation, and the service answers with the validation result.

The listings change only when the service changes.
A service should support conditional requests and caching for them:
it sends `ETag` and `Cache-Control` with a listing, and answers a request whose `If-None-Match` names the current
entity tag with `304` (Not Modified), carrying the same `ETag` and `Cache-Control` (section 15.4.5 of [cite](#RFC9110)).

Existing services can offer these endpoints next to their current ones.
For example, the CSAF validator service of Secvisogram offers `GET /api/v1/tests` and `POST /api/v1/validate`
(<https://github.com/secvisogram/csaf-validator-service>).

> Editor's note: open for the TC: the path of the validation endpoint
> (proposals in issue 1231: `/validate`, `/validations`, the CSAF version in the path, one path per preset),
> and whether listings without a CSAF version in the path refer to the newest version the service supports.
> Also open: whether a service may keep validation results for later retrieval
> (`201` (Created) with a `Location`, or asynchronous validation with `202` (Accepted)),
> which needs an endpoint to retrieve them; this interface defines none.
