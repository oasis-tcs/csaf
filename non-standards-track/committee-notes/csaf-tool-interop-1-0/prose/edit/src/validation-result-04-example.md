## Example Validation Result

The following SARIF log is the result of validating a CSAF 2.1 security advisory with the tests 6.1.1, 6.1.2, 6.1.27.1, and 6.2.1,
where the request also named a test 6.9.99 that the validator does not implement.
Test 6.1.1 fails with an error, so the document is invalid, although the run did not execute every test of the preset `basic`.
Test 6.2.1 fails with a warning, test 6.1.2 passes, and test 6.1.27.1 does not apply to a security advisory.
The run states the CSAF version 2.1 in its property bag, and names the missing test 6.9.99 only in its notification.
The log validates against the SARIF 2.1.0 schema.

*Example 1:*

```json
{
  "$schema": "https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json",
  "version": "2.1.0",
  "runs": [
    {
      "tool": {
        "driver": {
          "name": "example-csaf-validator",
          "version": "1.2.3",
          "informationUri": "https://validator.example.com/",
          "rules": [
            {
              "id": "6.1.1",
              "name": "missing-definition-of-product-id",
              "shortDescription": { "text": "Missing Definition of Product ID" },
              "defaultConfiguration": { "level": "error" }
            },
            {
              "id": "6.1.2",
              "name": "multiple-definition-of-product-id",
              "shortDescription": { "text": "Multiple Definition of Product ID" },
              "defaultConfiguration": { "level": "error" }
            },
            {
              "id": "6.1.27.1",
              "name": "document-notes",
              "shortDescription": { "text": "Document Notes" },
              "defaultConfiguration": { "level": "error" }
            },
            {
              "id": "6.2.1",
              "name": "unused-definition-of-product-id",
              "shortDescription": { "text": "Unused Definition of Product ID" },
              "defaultConfiguration": { "level": "warning" }
            }
          ]
        }
      },
      "properties": { "csafVersion": "2.1" },
      "invocations": [
        {
          "executionSuccessful": true,
          "toolConfigurationNotifications": [
            {
              "descriptor": { "id": "UnknownTest" },
              "associatedRule": { "id": "6.9.99" },
              "level": "warning",
              "message": { "text": "Test 6.9.99 is not implemented by this validator and was not run." }
            }
          ]
        }
      ],
      "artifacts": [
        {
          "location": { "uri": "example-company-2026-0001.json" },
          "hashes": { "sha-256": "4b1c6a9f0e8d7c2b3a5f6e7d8c9b0a1f2e3d4c5b6a7f8e9d0c1b2a3f4e5d6c7b" }
        }
      ],
      "results": [
        {
          "ruleId": "6.1.1",
          "ruleIndex": 0,
          "kind": "fail",
          "level": "error",
          "message": { "text": "Product ID CSAFPID-9080700 is referenced but not defined." },
          "locations": [
            {
              "physicalLocation": { "artifactLocation": { "index": 0 } },
              "logicalLocations": [
                { "fullyQualifiedName": "/vulnerabilities/0/product_status/known_affected/0", "kind": "value" }
              ]
            }
          ]
        },
        {
          "ruleId": "6.1.2",
          "ruleIndex": 1,
          "kind": "pass",
          "level": "none",
          "message": { "text": "Multiple Definition of Product ID: passed." }
        },
        {
          "ruleId": "6.1.27.1",
          "ruleIndex": 2,
          "kind": "notApplicable",
          "level": "none",
          "message": { "text": "Document Notes: not applicable to the document category csaf_security_advisory." }
        },
        {
          "ruleId": "6.2.1",
          "ruleIndex": 3,
          "kind": "fail",
          "level": "warning",
          "message": { "text": "Product ID CSAFPID-9080701 is defined but never used." },
          "locations": [
            {
              "physicalLocation": { "artifactLocation": { "index": 0 } },
              "logicalLocations": [
                { "fullyQualifiedName": "/product_tree/full_product_names/1/product_id", "kind": "value" }
              ]
            }
          ]
        }
      ]
    }
  ]
}
```
