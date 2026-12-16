## Security Considerations

A validation service receives whole CSAF documents, also documents that are not meant for the public.
Section 8 of [cite](#CSAF-v2.1) applies; this section adds what follows from offering validation as a service.

A validation service should answer over HTTPS only (section 4.2.2 of [cite](#RFC9110)), for every endpoint.
It should not answer over unencrypted HTTP, not even with a redirect to HTTPS:
by the time of the redirect, the client has already sent the document unencrypted.
This follows section 7.1.3 of [cite](#CSAF-v2.1), which requires an encrypted transport
whenever a CSAF document crosses organizational boundaries.

Sending a document to a validation service shares it with the operator of the service.
A client should send a document that is not labeled TLP:CLEAR only to a service whose operator may receive it under its label,
for example a service of the issuing party itself.
Such a service should authenticate its clients by TLS client authentication, access tokens, or another automatable method,
as section 7.1.5 of [cite](#CSAF-v2.1) requires for access-protected CSAF documents.

A validation service should not keep the documents it validates, nor the validation results, after it has answered,
and should not write either into its logs.
The results quote the document in their messages and point into it with their locations,
so they carry the label of the document.
A service that keeps documents or results all the same, for example to diagnose a fault, should state so and protect them like the documents.

Some tests request resources that the document names, for example the URLs of references
(the preset `non-external-request-free`, section 6.4 of [cite](#CSAF-v2.1)).
A service that runs them contacts these resources on behalf of its client:
the requests disclose the URLs of a document that may not be public yet,
and can reach networks that the service sees but the client should not.
A service should run such tests only when the request selects them,
and should not let them reach addresses inside its own network.
