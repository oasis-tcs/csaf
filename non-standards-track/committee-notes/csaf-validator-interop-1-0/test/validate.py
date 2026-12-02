#! /usr/bin/env python
"""Validate the OpenAPI description and the examples of this Committee Note, offline.

1. The OpenAPI description is checked with openapi-spec-validator, with the SARIF schema URL
   resolved to the copy under referenced_schema/ (no network access).
   The published SARIF 2.1.0 schema gives the string items of stackFrame.parameters the default [],
   which openapi-spec-validator rejects; this step uses a copy without that one default (KNOWN_SARIF_DEFECT).
   Reported as https://github.com/oasis-tcs/sarif-spec/issues/804.
2. Every example in the OpenAPI description is validated against the schema it illustrates.
3. Every SARIF log under examples/ is validated against the SARIF 2.1.0 schema.

Usage (from any directory): python test/validate.py
Requires: jsonschema, referencing, pyyaml, openapi-spec-validator.
"""

import copy
import json
import pathlib
import sys
import tempfile
from typing import Any

import yaml
from jsonschema import Draft4Validator, Draft202012Validator, FormatChecker
from openapi_spec_validator import validate as validate_openapi
from referencing import Registry
from referencing.exceptions import Unresolvable
from referencing.jsonschema import DRAFT4, DRAFT202012

ROOT = pathlib.Path(__file__).resolve().parent.parent
OPENAPI_PATH = ROOT / 'schema' / 'validation-service.openapi.yaml'
SARIF_PATH = ROOT / 'referenced_schema' / 'sarif' / 'sarif-schema-2.1.0.json'
SARIF_URL = 'https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json'
OPENAPI_URI = 'urn:csaf-validator-interop:openapi'
MESSAGE_LIMIT = 200
KNOWN_SARIF_DEFECT = (
    'definitions',
    'stackFrame',
    'properties',
    'parameters',
    'items',
)  # {"type": "string", "default": []}


def _without_known_defect(sarif: dict[str, Any]) -> dict[str, Any]:
    """Return a copy of the SARIF schema without the default [] on the string items of stackFrame.parameters."""
    patched = copy.deepcopy(sarif)
    node = patched
    for key in KNOWN_SARIF_DEFECT:
        node = node[key]
    if node.get('default') != []:
        raise SystemExit('the known SARIF schema defect is gone: remove KNOWN_SARIF_DEFECT from test/validate.py')
    del node['default']
    return patched


def _rewrite_refs(node: Any, old: str, new: str) -> Any:
    """Return a copy of node with every $ref starting with old starting with new instead."""
    if isinstance(node, dict):
        return {
            k: (v.replace(old, new, 1) if k == '$ref' and isinstance(v, str) else _rewrite_refs(v, old, new))
            for k, v in node.items()
        }
    if isinstance(node, list):
        return [_rewrite_refs(v, old, new) for v in node]
    return node


def _schema_validator(registry: Registry, pointer: str) -> Draft202012Validator:
    """Return a validator for the schema at pointer within the OpenAPI description."""
    return Draft202012Validator({'$ref': f'{OPENAPI_URI}#{pointer}'}, registry=registry, format_checker=FormatChecker())


def _errors(validator: Draft4Validator | Draft202012Validator, instance: Any) -> list[str]:
    """Return the validation errors of instance, with a reference that leads nowhere as an error too."""
    try:
        return [f'{e.json_path}: {e.message}' for e in validator.iter_errors(instance)]
    except Unresolvable as exc:
        return [f'unresolvable reference: {exc}']


def _report(label: str, errors: list[str]) -> int:
    print(f"{'FAIL' if errors else 'OK  '} {label}")
    for error in errors:
        print(f'     {error[:MESSAGE_LIMIT]}')
    return 1 if errors else 0


def main() -> int:
    openapi = yaml.safe_load(OPENAPI_PATH.read_text(encoding='utf-8'))
    sarif = json.loads(SARIF_PATH.read_text(encoding='utf-8'))
    failures = 0

    defect = '/'.join(KNOWN_SARIF_DEFECT)
    label = (
        f'{OPENAPI_PATH.relative_to(ROOT)} is a valid OpenAPI 3.1 description (SARIF schema without {defect}/default)'
    )
    with tempfile.TemporaryDirectory() as work:
        patched_path = pathlib.Path(work) / SARIF_PATH.name
        patched_path.write_text(json.dumps(_without_known_defect(sarif)), encoding='utf-8')
        try:
            validate_openapi(_rewrite_refs(openapi, SARIF_URL, patched_path.as_uri()), base_uri=OPENAPI_PATH.as_uri())
            failures += _report(label, [])
        except Exception as exc:  # pylint: disable=broad-exception-caught  # report any validator failure as a finding
            failures += _report(label, [str(exc).splitlines()[0]])

    registry = Registry().with_resources(
        [(OPENAPI_URI, DRAFT202012.create_resource(openapi)), (SARIF_URL, DRAFT4.create_resource(sarif))]
    )
    examples = openapi['components']['examples']
    checks = [
        ('TestListing', '/paths/~1csaf~1{csaf-version}~1tests/get/responses/200/content/application~1json/schema'),
        ('PresetListing', '/paths/~1csaf~1{csaf-version}~1presets/get/responses/200/content/application~1json/schema'),
        ('ProblemNotJson', '/components/schemas/Problem'),
    ]
    for name, pointer in checks:
        errors = _errors(_schema_validator(registry, pointer), examples[name]['value'])
        failures += _report(f'example {name} against {pointer}', errors)

    external = (OPENAPI_PATH.parent / examples['ValidationResult']['externalValue']).resolve()
    for log_path in sorted({external, *(ROOT / 'examples').glob('*.sarif.json')}):
        log = json.loads(log_path.read_text(encoding='utf-8'))
        label = str(log_path.relative_to(ROOT))
        errors = _errors(Draft4Validator(sarif), log)
        failures += _report(f'{label} against the SARIF 2.1.0 schema', errors)
        errors = _errors(_schema_validator(registry, '/components/schemas/SarifLog'), log)
        failures += _report(f'{label} against components/schemas/SarifLog', errors)

    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main())
