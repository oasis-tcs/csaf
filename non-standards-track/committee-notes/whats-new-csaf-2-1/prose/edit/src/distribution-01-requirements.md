## Requirements{#requirement-changes}

- Requirements 4 and 5 use TLP v2.0: requirement 4 concerns `TLP:CLEAR`, requirement 5 adds `TLP:AMBER+STRICT` to the labels
  that need access protection.
- Requirement 19 "Signatures" requires ASCII armored signatures that remain valid for at least 30 days, ideally 90 days,
  and tells tools how to report signatures that expire sooner.
- Requirement 24 "HTTP User-Agent" is new: access to CSAF files does not depend on the User-Agent,
  except for temporary blocking during a security incident.
- Requirement 25 "Access-Control-Allow-Origin" is new: the server should allow cross-origin access, so that browser-based clients can retrieve CSAF data.
- Section 7.3.3 of CSAF 2.1 describes how to find an `aggregator.json`.
