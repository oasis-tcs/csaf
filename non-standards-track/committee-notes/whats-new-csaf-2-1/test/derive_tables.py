#!/usr/bin/env python
"""Derive the change tables of the Committee Note from the pinned CSAF 2.0 and CSAF 2.1 schemas and test catalogs.

Without options, check that the tables in prose/edit/src/ are current and that every removed element
has an entry in replacements.json (exit 1 if not); with --write, write the tables.
With --refresh-catalogs, extract the test catalogs from the specification sources at their git tags.
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
NOTE = HERE.parent
SCHEMAS = NOTE / 'referenced_schema'
SRC = NOTE / 'prose' / 'edit' / 'src'
REPLACEMENTS = HERE / 'replacements.json'

OLD, NEW = 'csaf-v2.0-os', 'csaf-v2.1-cs01'
SCHEMA_FILES = {
    'csaf': ('csaf_json_schema.json', 'csaf.json'),
    'provider': ('provider_json_schema.json', 'provider.json'),
    'aggregator': ('aggregator_json_schema.json', 'aggregator.json'),
}
SCHEMA_URL = re.compile(
    r'^https://docs\.oasis-open\.org/csaf/csaf/v2\.[01]/(?:schema/)?(csaf|provider|aggregator|extension-content|extension-metadata|extension-metaschema)(?:_json_schema)?\.json$'
)
CATALOGS = {
    OLD: ('csaf-2.0-os', 'csaf_2.0/prose/csaf-v2-editor-draft.md'),
    NEW: ('csaf-2.1-cs-01-20261109-rc1', 'csaf_2.1/prose/share/csaf-v2.1-draft.md'),
}
TEST_HEADING = re.compile(r'^#{3,5} (6\.[123]\.\d+(?:\.\d+)?) (.*?)\s*(?:<a id=.*)?$')
SCALAR_FACTS = (
    'type', 'const', 'format', 'pattern', 'minLength', 'maxLength', 'minItems', 'maxItems',
    'minimum', 'maximum', 'uniqueItems', 'minProperties', 'default', 'additionalProperties',
)  # fmt: skip
TIERS = {'6.1': 'mandatory', '6.2': 'recommended', '6.3': 'informative'}


def segment(name: str) -> str:
    """Return the JSONPath step for a property name."""
    return f'.{name}' if re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', name) else f"['{name}']"


def pointer_to_path(pointer: str) -> str:
    """Translate a JSON pointer into a schema into the element path it names."""
    path, steps = '$', iter(s.replace('~1', '/').replace('~0', '~') for s in pointer.strip('/').split('/') if s)
    for step in steps:
        if step == 'properties':
            path += segment(next(steps))
        elif step == '$defs':
            path += "['$defs']" + segment(next(steps))
        elif step == 'items':
            path += '[*]'
        else:
            path += f'/{step}'
    return path


def reference(ref: str) -> str:
    """Name a $ref target independently of the CSAF version that holds it."""
    target, _, pointer = ref.partition('#')
    if not target:
        return pointer_to_path(pointer)
    known = SCHEMA_URL.match(target)
    if not known:
        return ref
    return f'{known[1]}: {pointer_to_path(pointer)}' if pointer else f'{known[1]} schema'


def facts(node: dict[str, Any], required: bool) -> dict[str, Any]:
    """Collect the comparable facts of one schema node."""
    found: dict[str, Any] = {k: node[k] for k in SCALAR_FACTS if k in node}
    if isinstance(found.get('additionalProperties'), dict):
        found['additionalProperties'] = True
    if 'enum' in node:
        found['enum'] = sorted(map(str, node['enum']))
    if '$ref' in node:
        found['$ref'] = reference(node['$ref'])
    for combinator in ('oneOf', 'anyOf'):
        if combinator in node:
            found[combinator] = [
                reference(alt['$ref']) if '$ref' in alt else json.dumps(alt, sort_keys=True) for alt in node[combinator]
            ]
    if 'dependentRequired' in node:
        found['dependentRequired'] = json.dumps(node['dependentRequired'], sort_keys=True)
    found['required'] = required
    return found


def walk(
    node: dict[str, Any], path: str, required: bool, out: dict[str, dict[str, Any]], titles: dict[str, str]
) -> None:
    """Record the facts of a node and its descendants by element path."""
    out[path] = facts(node, required)
    titles[path] = node.get('title', '')
    needed = set(node.get('required', []))
    for name, child in node.get('properties', {}).items():
        walk(child, path + segment(name), name in needed, out, titles)
    if isinstance(node.get('items'), dict):
        walk(node['items'], path + '[*]', False, out, titles)
    if isinstance(node.get('additionalProperties'), dict):
        walk(node['additionalProperties'], path + '.*', False, out, titles)


def elements(schema: dict[str, Any]) -> tuple[dict[str, dict[str, Any]], dict[str, str]]:
    """Return the facts and titles of every element of a schema, definitions first."""
    out: dict[str, dict[str, Any]] = {}
    titles: dict[str, str] = {}
    for name, definition in schema.get('$defs', {}).items():
        walk(definition, f"$['$defs']{segment(name)}", False, out, titles)
    top = {k: v for k, v in schema.items() if k not in ('$defs',)}
    for name, child in top.get('properties', {}).items():
        walk(child, '$' + segment(name), name in set(top.get('required', [])), out, titles)
    return out, titles


def describe(old: dict[str, Any], new: dict[str, Any]) -> list[str]:
    """Describe in words how the facts of one element changed."""
    changes = []
    if 'const' in new and 'enum' in old and 'const' not in old and 'enum' not in new:
        changes.append(f'single value {show(new["const"])} (was {show(old["enum"])})')
        old, new = {k: v for k, v in old.items() if k != 'enum'}, {k: v for k, v in new.items() if k != 'const'}
    for key in sorted(set(old) | set(new)):
        before, after = old.get(key), new.get(key)
        if before == after:
            continue
        if key == 'additionalProperties' and after is False:
            changes.append('closed: no additional properties')
        elif key == 'uniqueItems' and after is True:
            changes.append('items unique')
        elif key == '$ref' and before is None:
            changes.append(f'refers to `{after}`')
        elif key == 'required':
            changes.append('now required' if after else 'no longer required')
        elif key == 'enum' and before and after:
            added, removed = [v for v in after if v not in before], [v for v in before if v not in after]
            changes.append('; '.join(filter(None, [
                'values added: ' + ', '.join(f'`{v}`' for v in added) if added else '',
                'values removed: ' + ', '.join(f'`{v}`' for v in removed) if removed else '',
            ])))  # fmt: skip
        elif key in ('pattern', 'dependentRequired', 'oneOf', 'anyOf') and before is not None and after is not None:
            changes.append(f'{key} changed')
        elif before is None:
            changes.append(f'{key} added: {show(after)}' if key not in ('pattern',) else 'pattern added')
        elif after is None:
            changes.append(f'{key} removed (was {show(before)})' if key not in ('pattern',) else 'pattern removed')
        else:
            changes.append(f'{key}: {show(before)} -> {show(after)}')
    return changes


def show(value: Any) -> str:
    """Render a fact value as inline code."""
    if isinstance(value, list):
        return ', '.join(f'`{v}`' for v in value)
    return f'`{json.dumps(value) if not isinstance(value, str) else value}`'


def cell(text: str) -> str:
    """Escape a table cell."""
    return text.replace('|', '\\|')


def table(caption: str, label: str, header: list[str], rows: list[list[str]]) -> list[str]:
    """Render a GFM table with its nide caption, or a sentence when there are no rows."""
    if not rows:
        return ['None.', '']
    lines = ['| ' + ' | '.join(header) + ' |', '|' + '|'.join(':---' for _ in header) + '|']
    lines += ['| ' + ' | '.join(cell(c) for c in row) + ' |' for row in rows]
    return lines + ['', f'Table: {caption}.{{#tab:{label}}}', '']


def schema_section(
    kind: str, number: str, heading: str, replacements: dict[str, dict[str, str]], problems: list[str]
) -> list[str]:
    """Render the new, changed and removed elements of one schema."""
    old_file, new_file = SCHEMA_FILES[kind]
    old, _ = elements(json.loads((SCHEMAS / OLD / old_file).read_text(encoding='utf-8')))
    new, titles = elements(json.loads((SCHEMAS / NEW / new_file).read_text(encoding='utf-8')))
    added = [p for p in new if p not in old]
    removed = [p for p in old if p not in new]
    changed = [(p, describe(old[p], new[p])) for p in new if p in old and old[p] != new[p]]
    for path in removed:
        if path not in replacements:
            problems.append(f'{kind}: removed element {path} has no entry in {REPLACEMENTS.name}')
    for path, entry in replacements.items():
        if path not in removed:
            problems.append(f'{kind}: {REPLACEMENTS.name} names {path}, which is not a removed element')
        elif entry.get('by') and entry['by'] not in new:
            problems.append(f'{kind}: replacement {entry["by"]} of {path} is not an element of CSAF 2.1')
    out = [f'## {number} {heading}{{#{kind}-schema-changes}}', '']
    out += [f'### {number}.1 New Elements{{#new-{kind}-elements}}', '']
    out += table(
        f'Elements new in the {heading} of CSAF 2.1',
        f'new-{kind}',
        ['Element', 'Title or Reference'],
        [[f'`{p}`', titles[p] or (f'see `{new[p]["$ref"]}`' if '$ref' in new[p] else '')] for p in added],
    )
    out += [f'### {number}.2 Changed Elements{{#changed-{kind}-elements}}', '']
    out += table(
        f'Elements changed in the {heading} from CSAF 2.0 to CSAF 2.1',
        f'changed-{kind}',
        ['Element', 'Change'],
        [[f'`{p}`', '; '.join(c)] for p, c in changed],
    )
    out += [f'### {number}.3 Removed Elements{{#removed-{kind}-elements}}', '']
    rows = [
        [
            f'`{p}`',
            f'`{replacements.get(p, {}).get("by")}`' if replacements.get(p, {}).get('by') else '-',
            replacements.get(p, {}).get('note', ''),
        ]
        for p in removed
    ]
    out += table(
        f'Elements of the {heading} of CSAF 2.0 removed in CSAF 2.1',
        f'removed-{kind}',
        ['CSAF 2.0 Element', 'CSAF 2.1 Successor', 'Note'],
        rows,
    )
    return out


def normalized(title: str) -> str:
    """Reduce a test title to lower-case words, so that case and punctuation changes do not count as renaming."""
    return re.sub(r'[^a-z0-9]+', ' ', title.lower()).strip()


def test_section(problems: list[str]) -> list[str]:
    """Render the renamed and new tests."""
    old = json.loads((HERE / f'test-catalog-{OLD}.json').read_text(encoding='utf-8'))
    new = json.loads((HERE / f'test-catalog-{NEW}.json').read_text(encoding='utf-8'))
    for number in old:
        if number not in new:
            problems.append(
                f'test {number} of CSAF 2.0 is gone from CSAF 2.1: the tables have no row for removed tests yet'
            )
    renamed = [[n, old[n], new[n]] for n in old if n in new and normalized(old[n]) != normalized(new[n])]
    out = ['## D.4 Tests{#test-changes}', '']
    out += ['### D.4.1 Renamed Tests{#renamed-tests}', '']
    out += table(
        'Tests of CSAF 2.0 with a new title in CSAF 2.1',
        'renamed-tests',
        ['Test', 'CSAF 2.0 Title', 'CSAF 2.1 Title'],
        renamed,
    )
    out += ['### D.4.2 New Tests{#new-tests}', '']
    rows = [[n, TIERS[n[:3]], new[n]] for n in new if n not in old]
    out += table('Tests new in CSAF 2.1', 'new-tests', ['Test', 'Kind', 'Title'], rows)
    return out


def derive() -> tuple[dict[Path, str], list[str]]:
    """Return the derived source files by path and the problems found."""
    replacements = json.loads(REPLACEMENTS.read_text(encoding='utf-8'))
    problems: list[str] = []
    lines = [
        '# Appendix D. Change Tables',
        '',
        'The tables in this appendix compare the JSON schemas and the tests of',
        'CSAF 2.0 [cite](#CSAF-v2.0) and CSAF 2.1 [cite](#CSAF-v2.1) element by element.',
        'An element is named by its path; a definition by `$[\'$defs\']` followed by its name, as in the CSAF 2.1 conformance clauses.',
        'An element defined through a reference to a definition is not repeated below it: the changes of the definition apply.',
        'Titles and descriptions of elements are not compared.',
        '',
    ]
    for number, kind, heading in (
        ('D.1', 'csaf', 'CSAF Schema'),
        ('D.2', 'provider', 'Provider Metadata Schema'),
        ('D.3', 'aggregator', 'Aggregator Schema'),
    ):
        lines += schema_section(kind, number, heading, replacements.get(kind, {}), problems)
    lines += test_section(problems)
    return {SRC / 'change-tables.md': '\n'.join(lines).rstrip('\n') + '\n'}, problems


def refresh_catalogs() -> None:
    """Extract the test catalogs (number and title per test) from the specification sources at their tags."""
    repository = NOTE.parents[2]
    for stage, (tag, source) in CATALOGS.items():
        text = subprocess.run(
            ['git', '-C', str(repository), 'show', f'{tag}:{source}'], check=True, capture_output=True, text=True
        ).stdout
        catalog = {m[1]: m[2].strip() for m in map(TEST_HEADING.match, text.splitlines()) if m}
        (HERE / f'test-catalog-{stage}.json').write_text(json.dumps(catalog, indent=2) + '\n', encoding='utf-8')
        print(f'{stage}: {len(catalog)} tests from {tag}:{source}')


def main(argv: list[str]) -> int:
    """Check or write the derived tables."""
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--write', action='store_true', help='write the derived tables instead of checking them')
    parser.add_argument(
        '--refresh-catalogs', action='store_true', help='extract the test catalogs from the git tags first'
    )
    options = parser.parse_args(argv)
    if options.refresh_catalogs:
        refresh_catalogs()
    derived, problems = derive()
    for path, text in derived.items():
        current = path.read_text(encoding='utf-8') if path.exists() else None
        if options.write and current != text:
            path.write_text(text, encoding='utf-8')
            print(f'wrote {path.relative_to(NOTE)}')
        elif not options.write and current != text:
            problems.append(f'{path.relative_to(NOTE)} is stale: run {Path(__file__).name} --write')
    for problem in problems:
        print(f'FAIL {problem}')
    if not problems:
        print('OK change tables are current and every removed element has a successor entry')
    return 1 if problems else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
