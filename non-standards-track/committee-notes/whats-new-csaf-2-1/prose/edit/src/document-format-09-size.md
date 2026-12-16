## Size of Documents{#size-changes}

Appendix C of CSAF 2.1 keeps the soft limits for the size of CSAF documents and their values.
It changes the following:

- The guidance is informative and says so in its wording: "should" and "should not" replace the SHOULD and SHOULD NOT of CSAF 2.0.
- The example limit for the file size is 150 MiB instead of 15 MB, and the file size includes the extensions used in the document.
- The limits for arrays, strings, enums, and URIs keep their values.
  The lists name the elements of CSAF 2.1, such as involvement, metrics, product paths, and extensions,
  as JSONPath expressions instead of the slash paths of CSAF 2.0.
- The structures in the `content` of an extension are not covered, as they depend on the extension.
  Boolean values are not covered either.
- `anyOf` and `allOf` of `const` values count as enums.
- Two subsections are new: Const (the `$schema` URL has at most 150 characters, other constant values at most 50)
  and UUID Length (at most 50 characters).
