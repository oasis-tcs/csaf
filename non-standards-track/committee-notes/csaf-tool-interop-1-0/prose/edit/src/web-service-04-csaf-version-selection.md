## CSAF Version Selection

The parameter `csaf-version` of a validation request selects the version of CSAF whose schema and tests apply:

- `auto` (the default): the version the document declares in `/document/csaf_version`;
- an explicit version, such as `2.0` or `2.1`: that version, whatever the document declares.

A value `latest` (the newest version the service supports) is not offered for validation.
The result of a validation should depend only on the document, the request, and the service version,
not on the day the request is made; and `auto` already follows the document to a newer CSAF version.
A client that wants the newest version reads the versions from the service and names one explicitly.

The two kinds of values differ in what they depend on:
an explicit version is a property of the request, while `auto` depends on the document in the body.
This is why the validation endpoint takes the version as a query parameter and the listings take it in the path.

> Editor's note: open for the TC: whether a service lists the CSAF versions it supports in a resource of its own,
> and whether `latest` is needed for listings.
