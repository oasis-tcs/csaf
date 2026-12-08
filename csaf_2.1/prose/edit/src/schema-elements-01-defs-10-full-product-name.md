### Full Product Name Type

Full Product Name (`full_product_name_t`) of value type `object` specifies information about the product and assigns the product ID.
The properties `name` and `product_id` are required. The property `product_identification_helper` is optional.

```{.yaml json-path="$['$defs'].full_product_name_t.properties"}
$defs:
  # ...
  full_product_name_t:
    name: String
    product_id: $defs.product_id_t
    product_identification_helper: Mapping
  # ...
```

#### Full Product Name Type - Name

Textual description of the product (`name`) has value type `string` with `1` or more characters.
The value SHOULD be the product's full canonical name, including version number and other attributes,
as it would be used in a human-friendly document.

*Examples 1:*

```
    Cisco AnyConnect Secure Mobility Client 2.3.185
    Microsoft Host Integration Server 2006 Service Pack 1
```

#### Full Product Name Type - Product ID

Product ID (`product_id`) holds a value of type Product ID (`product_id_t`).

#### Full Product Name Type - Product Identification Helper{#full-product-name-type-product-identification-helper}

Helper to identify the product (`product_identification_helper`) of value type `object` provides in its properties at least
one method which aids in identifying the product in an asset database.
Of the given eight properties `cpe`, `hashes`, `model_numbers`, `purls`, `sbom_urls`, `serial_numbers`, `skus`,
and `x_generic_uris`, `1` is mandatory.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper.properties"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      cpe: String.Pattern
      hashes: Sequence
      model_numbers: Sequence
      purls: Sequence
      sbom_urls: Sequence
      serial_numbers: Sequence
      skus: Sequence
      x_generic_uris: Sequence
  # ...
```

A helper to identify the product SHALL identify the product described by the `name` in its entirety.
A matching algorithm has to be able to rely on the `product_identification_helper` information during the matching without having to
check e.g. the branches hierarchy leading to the product.

Only exception is the use of a CPE with a version part of `*`:
A matching algorithm SHALL check whether a parent element along the path leading to the `product_identification_helper` exists,
that has the category `product_version_range`.
In such case, the corresponding value of the product version range SHALL be used as version information for the matching.

##### Full Product Name Type - Product Identification Helper - CPE

Common Platform Enumeration representation (`cpe`) has value type `string` of `5` or more characters with `pattern` (regular expression):

```
    ^((cpe:2\\.3:[aho\\*\\-](:(((\\?*|\\*?)([a-zA-Z0-9\\-\\._]|(\\\\[\\\\\\*\\?!\"#\\$%&'\\(\\)\\+,\\/:;<=>@\\[\\]\\^`\\{\\|\\}~]))+(\\?*|\\*?))|[\\*\\-])){5}(:(([a-zA-Z]{2,3}(-([a-zA-Z]{2}|[0-9]{3}))?)|[\\*\\-]))(:(((\\?*|\\*?)([a-zA-Z0-9\\-\\._]|(\\\\[\\\\\\*\\?!\"#\\$%&'\\(\\)\\+,\\/:;<=>@\\[\\]\\^`\\{\\|\\}~]))+(\\?*|\\*?))|[\\*\\-])){4})|([c][pP][eE]:\\/[AHOaho]?(:[A-Za-z0-9\\._\\-~%]*){0,6}))$
```

The Common Platform Enumeration (CPE) attribute refers to a method for naming platforms external to this specification.
See [cite](#CPE23-N) for details.

> Both, CPE 2.2 and CPE 2.3, are supported in CSAF.

##### Full Product Name Type - Product Identification Helper - Hashes

List of hashes (`hashes`) of value type `array` with `1` or more unique items
contains a list of cryptographic hashes usable to identify files.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..hashes"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      hashes: Sequence
      # ...
  # ...
```

Cryptographic hashes of value type `object` contains all information to identify a file based on its cryptographic hash values.
Any cryptographic hashes object has the two mandatory properties `file_hashes` and `filename`.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..hashes..properties"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      hashes:
      - # <hash-instance>:
        file_hashes: Sequence
        filename: String
      # ...
  # ...
```

List of file hashes (`file_hashes`) of value type `array` with `1` or more unique items
contains a list of cryptographic hashes for this file.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..hashes..file_hashes"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      hashes:
      - # <hash-instance>:
        file_hashes: Sequence
        # ...
      # ...
  # ...
```

Each File hash of value type `object` contains one hash value and algorithm of the file to be identified.
Any File hash object has the two mandatory properties `algorithm` and `value`.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..hashes..file_hashes..properties"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      hashes:
      - # <hash-instance>:
        file_hashes:
        - # <file_hash-instance>:
          algorithm: String.Pattern
          value: String.Pattern
        # ...
      # ...
  # ...
```

The Algorithm of the cryptographic hash representation (`algorithm`) has value type `string` with `1` or more characters
with `pattern` (regular expression):

```
    ^[0-9a-z][0-9a-z-]*$
```

The Algorithm of the cryptographic hash representation contains the name of the cryptographic hash algorithm used to calculate the value.
The default value for `algorithm` is `sha256`.
Secure cryptographic hash algorithms SHOULD be preferred.

*Examples 1:*

```
      blake2b512
      sha256
      sha3-512
      sha384
      sha512
```

These values are derived from the currently supported digests in OpenSSL [cite](#OPENSSL).
Leading dashes were removed.

> The command `openssl dgst -list` (Version 3.4.0 from 2024-10-22) outputs the following:
>
>```
>  Supported digests:
>  -blake2b512                -blake2s256                -md4                      
>  -md5                       -md5-sha1                  -mdc2
>  -ripemd                    -ripemd160                 -rmd160
>  -sha1                      -sha224                    -sha256
>  -sha3-224                  -sha3-256                  -sha3-384
>  -sha3-512                  -sha384                    -sha512
>  -sha512-224                -sha512-256                -shake128
>  -shake256                  -sm3                       -ssl3-md5
>  -ssl3-sha1                 -whirlpool
>```

The Value of the cryptographic hash representation (`value`) has value type `string` of `32` or more characters with `pattern` (regular expression):

```
    ^[0-9a-f]{32,}$
```

The Value of the cryptographic hash attribute contains the cryptographic hash value in lowercase hexadecimal representation.

*Examples 2:*

```
    37df33cb7464da5c7f077f4d56a32bc84987ec1d85b234537c1c1a4d4fc8d09dc29e2e762cb5203677bf849a2855a0283710f1f5fe1d6ce8d5ac85c645d0fcb3
    4775203615d9534a8bfca96a93dc8b461a489f69124a130d786b42204f3341cc
    9ea4c8200113d49d26505da0e02e2f49055dc078d1ad7a419b32e291c7afebbb84badfbd46dec42883bea0b2a1fa697c
```

The Filename representation (`filename`) of value type `string` with `1` or more characters contains the name of
the file which is identified by the hash values.

*Examples 3:*

```
    WINWORD.EXE
    msotadddin.dll
    sudoers.so
```

If the value of the hash matches and the filename does not, a user SHOULD prefer the hash value.
In such cases, the filename SHOULD be used as informational property.

##### Full Product Name Type - Product Identification Helper - Model Numbers

The list of models (`model_numbers`) of value type `array` with `1` or more unique items contains a list of model numbers.

A list of models SHOULD only be used if a certain range of model numbers with its corresponding software version is affected,
or the model numbers change during update.

This can also be used to identify hardware.
If necessary, the software, or any other related part, SHALL be bound to that via a product path.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..model_numbers"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      model_numbers: Sequence
      # ...
  # ...
```

Any given model number of value type `string` with at least `1` character represents a model number of the component to identify -
possibly with placeholders.

> The terms "model", "model number" and "model variant" are mostly used synonymously.
> Often it is abbreviated as "MN", "M/N" or "model no.".

If a part of a model number of the component to identify is given,
it SHALL begin at the first and end at the last character position of the string representing the targeted component.
The wildcard characters `?` (for a single character) and `*` (for zero or more characters) signal exclusion of characters at
these positions from matching.
This applies also to the first character.
An unescaped `*` SHALL be the only `*` wildcard in the string.
As part of the model number, the special characters `?`, `*` and `\` SHALL be escaped with `\`.

> Note: A backslash SHALL be escaped itself in a JSON string.

*Examples 1:*

```
    *-G109A/EU?
    2024-*
    6RA8096-4MV62-0AA0
    6RA801?-??V62-0AA0
    IC25T060ATCS05-0
```

##### Full Product Name Type - Product Identification Helper - PURLs{#full-product-name-type-product-identification-helper-purls}

List of PURLs (`purls`) of value type `array` with `1` or more unique items contains a list of Package-URL (PURL) identifiers.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..purls"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      purls: Sequence
      # ...
  # ...
```

A Package-URL representation has value type `string` of `7` or more characters with `pattern` (regular expression):

```
    ^pkg:[a-z][a-z0-9\\.\\-]*\\/.+
```

> The given pattern does not completely evaluate whether a PURL is valid according to the [cite](#ECMA-427) specification.
> It provides a more generic approach and general guidance to enable forward compatibility.
> CSAF uses only the canonical form of PURL to conform with section 3.3 of [cite](#RFC3986).
> Therefore, URLs starting with `pkg://` are considered invalid.

The PURL attribute refers to a method for reliably identifying and locating software packages external to this specification.
See [cite](#ECMA-427) and [cite](#PURL) for details.
Multiple PURLs can be specified to allow for identifiers to locate identical components in different locations.

If multiple PURLs are specified, they SHALL only differ in their qualifiers.
Otherwise, separate product branches SHOULD be used to differentiate between the components.

##### Full Product Name Type - Product Identification Helper - SBOM URLs

The list of SBOM URLs (`sbom_urls`) of value type `array` with `1` or more unique items
contains a list of URLs where SBOMs for this product can be retrieved.

> The SBOMs might differ in format or depth of detail. Currently supported formats are SPDX, CycloneDX, and SWID.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..sbom_urls"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      sbom_urls: Sequence
      # ...
  # ...
```

Any given SBOM URL of value type `string` with format `uri` contains a URL of one SBOM for this product.

*Examples 1:*

```
    https://raw.githubusercontent.com/CycloneDX/bom-examples/master/SBOM/keycloak-10.0.2/bom.json
    https://swinslow.net/spdx-examples/example4/main-bin-v2
```

##### Full Product Name Type - Product Identification Helper - Serial Numbers

The list of serial numbers (`serial_numbers`) of value type `array` with `1` or more unique items 
contains a list of serial numbers.

A list of serial numbers SHOULD only be used if a certain range of serial numbers with its corresponding software version is affected,
or the serial numbers change during update.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..serial_numbers"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      serial_numbers: Sequence
      # ...
  # ...
```

Any given serial number of value type `string` with at least `1` character represents a serial number of the component to identify -
possibly with placeholders.

If a part of a serial number of the component to identify is given,
it SHALL begin at the first and end at the last character position of the string representing the targeted component.
The wildcard characters `?` (for a single character) and `*` (for zero or more characters) signal exclusion of characters at
these positions from matching.
This applies also to the first character.
An unescaped `*` SHALL be the only `*` wildcard in the string.
As part of the serial number, the special characters `?`, `*` and `\` SHALL be escaped with `\`.

> Note: A backslash SHALL be escaped itself in a JSON string.

*Examples 1:*

```
    *RF8R71YR???
    11S45N0249Z1ZS9*
    DSEP147100
    L15-VM-???
    L234.696.30.044.712
```

##### Full Product Name Type - Product Identification Helper - SKUs

The list of stock keeping units (`skus`) of value type `array` with `1` or more unique items
contains a list of stock keeping units.

A list of stock keeping units SHOULD only be used if the list of product paths is used to decouple e.g. hardware from the software,
or the stock keeping units change during update.
In the latter case the remediations SHALL include the new stock keeping units or a description how it can be obtained.

> The use of the list of product paths in the first case is important.
> Otherwise, the end user is unable to identify which version (the affected or the not affected / fixed one) is used.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..skus"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      skus: Sequence
      # ...
  # ...
```

Any given stock keeping unit of value type `string` with at least `1` character represents a stock keeping unit (SKU)
of the component to identify - possibly with placeholders.

> Sometimes this is also called "item number", "article number" or "product number".

If a part of a stock keeping unit of the component to identify is given,
it SHALL begin at the first and end at the last character position of the string representing the targeted component.
The wildcard characters `?` (for a single character) and `*` (for zero or more characters) signal exclusion of characters at
these positions from matching.
This applies also to the first character.
An unescaped `*` SHALL be the only `*` wildcard in the string.
As part of the stock keeping unit, the special characters `?`, `*` and `\` SHALL be escaped with `\`.

> Note: A backslash SHALL be escaped itself in a JSON string.

*Examples 1:*

```
    11????2
    320196154130703
    i800*
    i8005-5.0
    2.063.*.?:221-A
```

##### Full Product Name Type - Product Identification Helper - Generic URIs

List of generic URIs (`x_generic_uris`) of value type `array` with `1` or more unique items
contains a list of identifiers which are
either vendor-specific or derived from a standard not yet supported.

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..x_generic_uris"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      x_generic_uris: Sequence
  # ...
```

Any such Generic URI item of value type `object` provides the two mandatory properties Namespace (`namespace`) and URI (`uri`).

```{.yaml json-path="$['$defs'].full_product_name_t..product_identification_helper..x_generic_uris..properties"}
$defs:
  # ...
  full_product_name_t:
    # ...
    product_identification_helper:
      # ...
      x_generic_uris:
      - # <x_generic_uri-instance>:
        namespace: String.URI
        uri: String.URI
  # ...
```

The namespace of the generic URI (`namespace`) of value type `string` with format `uri` refers to a URL which provides
the name and knowledge about the specification used or is the namespace in which these values are valid.

The URI (`uri`) of value type `string` with format `uri` contains the identifier itself.

> These elements can be used to reference a specific component from an SBOM:

*Example 1 (linking a component from a CycloneDX SBOM using the bomlink mechanism):*

```
          "x_generic_uris": [
            {
              "namespace": "https://cyclonedx.org/capabilities/bomlink/",
              "uri": "urn:cdx:411dafd2-c29f-491a-97d7-e97de5bc2289/1#pkg:maven/org.jboss.logging/jboss-logging@3.4.1.Final?type=jar"
            }
          ]
```

*Example 2 (linking a component from an SPDX SBOM):*

```
          "x_generic_uris": [
            {
              "namespace": "https://spdx.github.io/spdx-spec/v2.3.1/document-creation-information/#65-spdx-document-namespace-field",
              "uri": "https://swinslow.net/spdx-examples/example4/main-bin-v2#SPDXRef-libc"
            }
          ]
```

#### Full Product Name Type - Extensions

Product-level Extensions (`x_extensions`) of value type Extensions Type (`extensions_t`) contains list of extensions valid
at the full product name element level of the CSAF document and associated with this full product name element.

```{.yaml json-paths="$['$defs'].full_product_name_t..x_extensions, $['$defs'].extensions_t..properties"}
$defs:
  # ...
  full_product_name_t:
    # ...
    x_extensions:  # $defs.extensions_t
    - # <x_extension-instance>:
      $schema: String
      category: String.Enum
      content: Mapping
      critical: Boolean
      # ...
  # ...
```
