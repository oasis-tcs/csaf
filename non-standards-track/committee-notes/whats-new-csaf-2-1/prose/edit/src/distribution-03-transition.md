## Transition from CSAF 2.0{#transition}

Section 7.4 of CSAF 2.1 recommends a transition period in which a provider serves both versions:

1. The provider announces the beginning of the transition, the roll-over date at which CSAF 2.1 becomes authoritative,
   and the end after which CSAF 2.0 is no longer maintained.
2. Provider metadata for each version is served at `/.well-known/csaf/v2.0/provider-metadata.json` and
   `/.well-known/csaf/v2.1/provider-metadata.json`; the unversioned well-known URL serves the authoritative version, without redirects.
3. Before the roll-over date, the provider converts its CSAF 2.0 documents.
4. After the end of the transition, the CSAF 2.0 files are removed or made inaccessible and may be archived
   at `/.well-known/csaf/archive/`, for example as `v2.0.tar.zst` with a hash.

Aggregators follow a corresponding process (section 7.4.4 of CSAF 2.1).
