## Product Tree{#product-tree}

### Product Paths

`$.product_tree.product_paths` replaces `$.product_tree.relationships`.
A product path starts at a `beginning_product_reference` and continues through a list of `subpaths`,
each with a relationship category and a `next_product_reference`; the product it defines is given in `full_product_name`.
A CSAF 2.0 relationship is a product path with one subpath.
Appendix D of CSAF 2.1 shows when chained product paths can be collapsed.

### Branches

The branch category `platform` is new; the category `legacy` is removed.
CSAF 2.1 adds conventions on branch recursion and on hardware and software in the product tree (sections 5.5 and 5.6 of CSAF 2.1),
and tests that reject stacked branch categories (6.1.57) and `product_version` and `product_version_range` in one path (6.1.58).

### Product Identification Helper

- `purls` replaces `purl`: a product can be identified by several PURLs, and test 6.1.42 checks their qualifiers.
- A value in `model_numbers`, `serial_numbers`, or `skus` spans the whole identifier from its first to its last character.
  The wildcards `?` (one character) and `*` (zero or more characters) exclude positions from matching, and `\` escapes them.
  CSAF 2.0 treated these values as implicitly open-ended, which made a match of fixed length impossible.
- The patterns of `cpe` and of hash values are revised; a hash algorithm follows a pattern of its own, and test 6.1.63 checks
  that a hash value has the length of its algorithm.
- `hashes`, `file_hashes`, `sbom_urls`, `skus`, and `x_generic_uris` have unique items.

Notes can refer to products and product groups (`product_ids`, `group_ids` in `$['$defs'].notes_t`),
so a note can state that it applies to some products only.
