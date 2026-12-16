# Referenced Schema

Copies of the JSON schemas this Committee Note compares, kept here so that the change tables stay tied to the stages they describe
while the CSAF 2.1 sources of this repository move on.

| Path              | Source (git tag of this repository)                       | Files                                                                                        |
|:------------------|:----------------------------------------------------------|:---------------------------------------------------------------------------------------------|
| `csaf-v2.0-os/`   | `csaf-2.0-os`, folder `csaf_2.0/json_schema/`             | `csaf_json_schema.json`, `provider_json_schema.json`, `aggregator_json_schema.json`          |
| `csaf-v2.1-cs01/` | `csaf-2.1-cs-01-20261109-rc1`, folder `csaf_2.1/json_schema/` | `csaf.json`, `provider.json`, `aggregator.json`, `extension-*.json`, `meta.json`         |

SHA-256 of the copies:

    876548f33947186b2415bb1550a50348fe69b118309dad82e68f1eba3d679dca  csaf-v2.0-os/aggregator_json_schema.json
    29c114b35b0a30831f1674f2ab8b3ed9b2890cfeaa63b924ac6ed9d70ef44262  csaf-v2.0-os/csaf_json_schema.json
    0270d0cfadf5202ff83a63502012a407e0e8ec3194a07296f13641c9f5630aba  csaf-v2.0-os/provider_json_schema.json
    516626af77fc0fd4cb17fdfaf0c973120bb49e347477c8927633551a62dc4380  csaf-v2.1-cs01/aggregator.json
    72fcadc3e1a4dc48a7c6dcca8840e38fa3bceb7e3aba00c7ac2254f6e24659e7  csaf-v2.1-cs01/csaf.json
    49481571a602cc47b85d8acd2f64280e56152d03573f85aa348133bcf93af40b  csaf-v2.1-cs01/extension-content.json
    0b51812e5d7310c5fc469132a8f119d471533fa97b83c112fc8bb09cea44c821  csaf-v2.1-cs01/extension-metadata.json
    bfca58a861ddcd8eb45ca73d25f6e33a994a134987e597e443fd4e7eb0b69703  csaf-v2.1-cs01/extension-metaschema.json
    288f80a579bfbe3ba2d159ed70720832287418211294695a8dc429adf6df62bf  csaf-v2.1-cs01/meta.json
    1d5743b6a402bcc02099ca96cb54c6bade63f8f10920f4065b4b015ba381cb4d  csaf-v2.1-cs01/provider.json

CSAF 2.0 Errata 01 changes only `aggregator_json_schema.json` (`mirror` to `mirrors` in a `required` list); the prose says so.
