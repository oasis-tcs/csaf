# Web Service Interface

This section recommends a common interface for validation services:
which endpoints a validation service provides, what they accept and return, and how it reports bad requests.

The interface is resource-oriented, at level 2 of the Richardson maturity model:
resources have their own URLs, and the HTTP methods and status codes keep their meaning [cite](#RFC9110).
Listings of tests and presets are cacheable resources, and validation results are SARIF logs (section [sec](#validation-result)).
An OpenAPI description [cite](#OpenAPI-v3.1.0) of the interface accompanies this Committee Note.

> Editor's note: the OpenAPI description is `schema/validation-service.openapi.yaml`;
> `test/validate.py` checks it and the examples offline.
