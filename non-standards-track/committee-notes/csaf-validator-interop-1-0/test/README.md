# Test

`validate.py` checks the OpenAPI description and the examples of this Committee Note, without network access:

1. `schema/validation-service.openapi.yaml` is a valid OpenAPI 3.1 description, with all references resolved
   (the SARIF schema from `referenced_schema/sarif/`).
2. The examples in the OpenAPI description are valid against the schemas they illustrate.
3. The SARIF logs under `examples/` are valid against the SARIF 2.1.0 schema and against the validation response schema.

Run it from any directory:

    pip install jsonschema referencing pyyaml openapi-spec-validator
    python test/validate.py

It prints one line per check (`OK` or `FAIL` with the reasons) and exits with 1 if any check fails.

The published SARIF 2.1.0 schema gives the string items of `stackFrame.parameters` the default `[]`
(an array default on string items), which openapi-spec-validator rejects.
For step 1 only, the script uses a copy without that one default; steps 2 and 3 use the published schema as is.
The defect is reported to the SARIF TC as <https://github.com/oasis-tcs/sarif-spec/issues/804>.
The script stops with a message when the defect is gone from the copy, so the workaround cannot outlive it.
