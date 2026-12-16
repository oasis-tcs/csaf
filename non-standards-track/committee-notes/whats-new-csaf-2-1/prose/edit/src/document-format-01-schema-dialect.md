## Schema Dialect and Validation{#schema-dialect-and-validation}

Both versions use the JSON Schema 2020-12 dialect.
CSAF 2.1 adds a metaschema (`meta.json`) that requires the format-assertion vocabulary,
so that a value with a `format` such as `date-time`, `email`, or `uri` is validated, not just annotated (section 2.2 of CSAF 2.1).
All CSAF 2.1 schemas use this metaschema.

Further changes apply across the schema:

- A CSAF 2.1 document states its schema in the new top-level property `$schema`.
  Provider metadata and aggregators carry the same property.
- Every object is closed: a property not defined by the schema makes a document invalid.
  CSAF 2.0 left many objects open, and its test 6.2.20 "Additional Properties" reported such properties as a warning.
- Lists whose items identify something are unique: hashes, file hashes, SBOM URLs, stock keeping units, generic URIs, and others.
- `csaf_version` has the single value `2.1`.
