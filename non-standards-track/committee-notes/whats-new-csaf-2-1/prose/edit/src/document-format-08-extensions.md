## Extensions{#extension-changes}

CSAF 2.0 had no defined way to add content beyond its schema.
CSAF 2.1 allows extensions in the property `x_extensions` at defined levels: the root, the document, a full product name,
a vulnerability, and the content of a metric (section 2.4 of CSAF 2.1).

Each extension has a `$schema`, a `category`, a `critical` flag, and its `content`, as defined by the extension content schema.
A CSAF Extension Schema is validated by the extension metaschema, and extension metadata describe requirements and incompatibilities for tools.
Extensions are official (specified by the CSAF TC), registered (specified by a named party and registered with the CSAF TC),
or experimental (not for production).

Conformance clauses 28 to 36 define extensions and their schemas, tests, specifications, bundles, packages, and collections.
Tests 6.1.60, 6.2.54, and 6.3.21 with their subtests check extensions.
