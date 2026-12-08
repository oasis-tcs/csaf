#!/usr/bin/env python3
"""Derive and check CSAF 2.1 from records: the tests, the status-remediation table and the presets.

  derive.py check   derive in memory and compare with csaf_2.1/: every file the same, or a listed known difference
  derive.py apply   write the derived files into csaf_2.1/ (after a record changed) and the views of this folder
  derive.py views   write only the views of this folder (views/)

The records (records/) are the source of what they cover; csaf_2.1/ stays the specification that is built and
published. Requires PyYAML. Paths are relative to this folder (the parent of bin/); --target names another tree.
"""

from __future__ import annotations

import argparse
import functools
import json
import pathlib
import re
import sys
from typing import Any

import yaml

ROOT = pathlib.Path(__file__).resolve().parents[1]
RECORDS = ROOT / 'records'
TESTS = RECORDS / 'tests'
VIEWS = ROOT / 'views'
KNOWN = RECORDS / 'known-differences.yaml'
TARGET = ROOT.parents[1] / 'csaf_2.1'  # the specification tree; main() sets it from --target
SRC = TARGET / 'prose' / 'edit' / 'src'
TESTCASES = TARGET / 'test' / 'validator' / 'data' / 'testcases.json'


def set_target(target: pathlib.Path) -> None:
    global TARGET, SRC, TESTCASES  # pylint: disable=global-statement
    TARGET = target.resolve()
    SRC = TARGET / 'prose' / 'edit' / 'src'
    TESTCASES = TARGET / 'test' / 'validator' / 'data' / 'testcases.json'


PATHS_FENCE = '```{.text sequence-of="jsonpath"}'
PATHS_LEAD = {1: 'The relevant path for this test is:', 2: 'The relevant paths for this test are:'}


def quote(text: str) -> str:
    return '\n'.join('> ' + line if line else '>' for line in text.split('\n'))


# -- Views from records (derive / check) --------------------------------------------------------------


def render_test(rec: dict[str, Any]) -> str:
    out = ['#' * rec['heading'] + ' ' + rec['title'] + (f'{{#{rec["anchor"]}}}' if 'anchor' in rec else '')]
    if 'blocks' in rec:  # migration fallback only; no record uses it any more
        out += rec['blocks']
    elif rec.get('status') == 'obsolete':
        out.append(quote(rec['reason']))
    else:
        if rec.get('statement'):
            out.append(rec['statement'])
        if 'applies-to' in rec:
            out += render_applies_to(rec['applies-to'])
        if 'paths' in rec:  # groups have none
            out.append(PATHS_LEAD[min(len(rec['paths']), 2)])
            out.append(PATHS_FENCE + '\n' + '\n'.join('  ' + p for p in rec['paths']) + '\n```')
        for n, ex in enumerate(rec.get('examples', []), 1):
            out.append(f'*Example {n} (which {ex["verdict"]} the test):*')
            out.append('```' + ex.get('fence', '') + '\n' + ex['json'] + '\n```')
            out += [quote(e) for e in ex.get('explanation', [])]
        out += rec.get('notes', [])
    return '\n\n'.join(out) + '\n'


@functools.cache
def profiles() -> dict[str, dict[str, Any]]:
    data = yaml.safe_load((RECORDS / 'profiles.yaml').read_text(encoding='utf-8'))
    return {p['id']: p for p in data['profiles']}


def render_applies_to(applies: dict[str, list[str]]) -> list[str]:
    """The prose for a test's document categories: `only` (a list, or the open CSAF Base profile) or `except`."""
    known = profiles()
    unknown = [c for c in applies.get('only', []) + applies.get('except', []) if c not in known]
    if unknown or len(applies) != 1:
        sys.exit(f'applies-to: unknown categories {unknown} or not exactly one of only / except: {applies}')
    if 'except' in applies:
        names = ' or '.join(f'"{known[c]["title"]}"' for c in applies['except'])
        return [f'This test SHALL be skipped for CSAF documents conforming the profile {names}.']
    only = applies['only']
    if [known[c].get('open') for c in only] == [True]:
        title = known[only[0]]['title']
        values = '\n'.join(f'>  {c}' for c in sorted(known))
        return [
            f'This test does only apply for CSAF documents with the profile "{title}".\n'
            f'Therefore, it SHALL be skipped if the document category matches one of the values defined for the profile other than "{title}".',
            f'> For CSAF 2.1, the test must be skipped for the following values in `$.document.category`:\n>\n> ```\n{values}\n> ```',
        ]
    lead = 'The relevant value for `$.document.category` is:' if len(only) == 1 else 'The relevant values for `$.document.category` are:'
    return [lead, '```\n' + '\n'.join('  ' + c for c in only) + '\n```']


def render_applicability(tests: list[dict[str, Any]]) -> str:
    """Test x document category for every test with `applies-to`; all other tests apply to every category."""
    known = profiles()
    lines = [
        '# Applicability by document category',
        '',
        'Tests not listed apply to every document category. `x`: the test applies to documents of that category.',
        'CSAF Base also covers every category value that belongs to no other profile.',
        '',
        '| test | ' + ' | '.join(p['title'] for p in known.values()) + ' |',
        '|:-----|' + '|'.join(':---:' for _ in known) + '|',
    ]
    for r in sorted((r for r in tests if 'applies-to' in r), key=number_key):
        a = r['applies-to']
        marks = ['x' if (c in a['only'] if 'only' in a else c not in a['except']) else '' for c in known]
        lines.append(f'| `{r["legacy"]["number"]}` {r["title"]} | ' + ' | '.join(marks) + ' |')
    return '\n'.join(lines) + '\n'


def load_tests() -> list[dict[str, Any]]:
    return [yaml.safe_load(p.read_text(encoding='utf-8')) for p in sorted(TESTS.glob('*.yaml'))]


def number_key(rec: dict[str, Any]) -> tuple[int, ...]:
    return tuple(int(part) for part in rec['legacy']['number'].split('.'))


def render_testcases(tests: list[dict[str, Any]], tables: dict[str, dict[str, Any]]) -> str:
    head = json.loads(TESTCASES.read_text(encoding='utf-8'))
    entries = []
    for r in sorted(tests, key=number_key):
        if 'fixtures' in r:
            fixtures = {k: list(v) for k, v in r['fixtures'].items()}
            if 'derive' in r:
                table = tables[r['derive']['table']]
                for kind in ('failures', 'valid'):
                    fixtures[kind] += [{'name': name, 'valid': kind == 'valid'} for name in derived_names(table, r['derive'][kind])]
            entries.append({'id': r['legacy']['number'], 'group': r['level']} | fixtures)
        entries += [{'id': s['number'], 'group': r['level']} | {k: v for k, v in s.items() if k not in ('number', 'topics')} for s in r.get('subtests', [])]
    suite = {k: v for k, v in head.items() if k != 'tests'} | {'tests': entries}
    return json.dumps(suite, indent=2, ensure_ascii=False) + '\n'


# -- Tables -------------------------------------------------------------------------------------------


def load_tables() -> dict[str, dict[str, Any]]:
    tables = {}
    for path in sorted((RECORDS / 'tables').glob('*.yaml')):
        table = yaml.safe_load(path.read_text(encoding='utf-8'))
        check_table(table)
        tables[table['id']] = table
    return tables


def table_cells(table: dict[str, Any]) -> list[tuple[str, str, str]]:
    """`(category, column id, verdict)` for every cell, row by row."""
    return [(cat, col['id'], v) for cat, row in table['cells'].items() for col, v in zip(table['columns'], row, strict=True)]


def check_table(table: dict[str, Any]) -> None:
    check_table_schema(table)  # first: a row or member the schema lacks would otherwise surface as a ranking error
    cells = table_cells(table)
    bad = [c for c in cells if c[2] not in table['verdicts']]
    verdict = {(cat, col): v for cat, col, v in cells}
    ranked = [verdict.get(tuple(pair), 'missing') for pair in table['ranking']]  # type: ignore[arg-type]
    expected = sorted((v for v in verdict.values() if v != 'prohibited'), key=table['verdicts'].index)
    if bad or ranked != expected or len({tuple(p) for p in table['ranking']}) != len(ranked):
        sys.exit(f'{table["id"]}: unknown verdicts {bad} or ranking is not allowed-then-discouraged, each cell once: {ranked}')


def schema_at(file: str, pointer: str) -> Any:
    """The node a JSON Pointer (RFC 6901) addresses in a schema file of the specification tree."""
    node = json.loads((TARGET / file).read_text(encoding='utf-8'))
    for part in pointer.lstrip('/').split('/'):
        node = node[part.replace('~1', '/').replace('~0', '~')]
    return node


def check_table_schema(table: dict[str, Any]) -> None:
    """Rows are exactly the schema enum; column members are exactly the schema properties, each once; fixtures are members."""
    schema = table['schema']
    rows, members = set(schema_at(schema['file'], schema['rows'])), set(schema_at(schema['file'], schema['members']))
    listed = [m for col in table['columns'] for m in col['members']]
    problems = [
        *(f'row {r!r} is not in the schema enum at {schema["rows"]}' for r in sorted(set(table['cells']) - rows)),
        *(f'schema value {r!r} has no row' for r in sorted(rows - set(table['cells']))),
        *(f'member {m!r} is not a schema property' for m in sorted(set(listed) - members)),
        *(f'schema property {m!r} is in no column' for m in sorted(members - set(listed))),
        *(f'member {m!r} is in more than one column' for m in sorted({m for m in listed if listed.count(m) > 1})),
        *(f'column {c["id"]!r} uses fixture {c["fixture"]!r}, not one of its members' for c in table['columns'] if c['fixture'] not in c['members']),
    ]
    if problems:
        sys.exit(f'{table["id"]} (checked against {schema["file"]}): ' + '; '.join(problems))


def _center(text: str, width: int) -> str:
    left = (width - len(text)) // 2
    return ' ' * left + text + ' ' * (width - len(text) - left)


def render_table_region(table: dict[str, Any]) -> str:
    """The prose between the region anchors: typesetting hints, the table, its caption, the ranked lists."""
    esc = {cat: cat.replace('_', '\\_') for cat in table['cells']}
    first = max(len('category value'), *map(len, esc.values())) + 2
    widths = [max(len(col['title']), *(len(row[i]) for row in table['cells'].values())) + 2 for i, col in enumerate(table['columns'])]
    rows = [
        '| ' + 'category value'.ljust(first - 1) + '|' + '|'.join(_center(c['title'], w) for c, w in zip(table['columns'], widths)) + '|',
        '|:' + '-' * (first - 1) + '|' + '|'.join(':' + '-' * (w - 2) + ':' for w in widths) + '|',
    ]
    rows += [
        '| ' + esc[cat].ljust(first - 1) + '|' + '|'.join(_center(v, w) for v, w in zip(row, widths)) + '|' for cat, row in table['cells'].items()
    ]
    title = {col['id']: col['title'] for col in table['columns']}
    verdict = {(cat, col): v for cat, col, v in table_cells(table)}
    out = ['\n'.join(table['legacy']['typesetting']), '\n'.join(rows), f'Table: {table["title"]}{{#{table["legacy"]["label"]}}}']
    for kind, lead in table['lead'].items():
        ranked = [(cat, col) for cat, col in table['ranking'] if verdict[(cat, col)] == kind]
        out += [lead, '\n'.join(f'{n}. `{cat}` and {title[col]}' for n, (cat, col) in enumerate(ranked, 1))]
    return '\n\n'.join(out)


def splice_region(text: str, region: dict[str, str], body: str) -> str:
    """Replace the lines strictly between the anchor lines `after` and `before` (`before: null`: to the end of the file)."""
    lines = text.split('\n')
    start = lines.index(region['after'])
    end = len(lines) - 1 if region['before'] is None else lines.index(region['before'])
    assert lines.count(region['after']) == 1 and (region['before'] is None or lines.count(region['before']) == 1) and start < end, region
    gap = [] if region['before'] is None else ['']
    return '\n'.join(lines[: start + 1] + [''] + body.split('\n') + gap + lines[end:])


def derived_name(table: dict[str, Any], cat: str, col: str) -> str:
    return 'derived/oasis_csaf_tc-csaf_2_1-2024-' + f'tab-{table["id"]}-{cat}-{col}'.replace('_', '-') + '.json'


def derived_names(table: dict[str, Any], verdicts: list[str]) -> list[str]:
    return [derived_name(table, cat, col) for cat, col, v in table_cells(table) if v in verdicts]


def derived_fixtures(table: dict[str, Any]) -> dict[pathlib.Path, str]:
    """One document per cell: the base fixture with one product in that status group and one remediation of that category."""
    data = TESTCASES.parent
    base = json.loads((data / table['fixture-base']).read_text(encoding='utf-8'))
    member = {col['id']: col for col in table['columns']}
    out = {}
    for cat, col, verdict in table_cells(table):
        doc = json.loads(json.dumps(base))
        name = derived_name(table, cat, col)
        stem = pathlib.Path(name).stem.removeprefix('oasis_csaf_tc-csaf_2_1-2024-')
        doc['document']['title'] = f'Derived Test: {table["title"]} ({cat} and {member[col]["title"]}: {verdict})'
        doc['document']['tracking']['id'] = f'OASIS_CSAF_TC-CSAF_2.1-2024-{stem.upper()}'
        vuln = doc['vulnerabilities'][0]
        pid = base['product_tree']['full_product_names'][0]['product_id']
        vuln['product_status'] = {member[col]['fixture']: [pid]}
        vuln['remediations'] = [{'category': cat, 'details': f'Derived from table {table["id"]}, cell ({cat}, {col}).', 'product_ids': [pid]}]
        out[data / name] = json.dumps(doc, indent=2, ensure_ascii=False) + '\n'
    return out


# -- Presets ------------------------------------------------------------------------------------------

LEVEL_SECTION = {'mandatory': '6.1', 'recommended': '6.2', 'informative': '6.3'}


def _labels() -> dict[str, str]:
    """Section number -> anchor, as nide assigns them (prose/edit/etc)."""
    return json.loads((TARGET / 'prose' / 'edit' / 'etc' / 'section-display-to-label.json').read_text(encoding='utf-8'))


def testables(tests: list[dict[str, Any]]) -> list[tuple[str, str, list[str]]]:
    """`(number, level, topics)` of every test; a section with sub-tests contributes its sub-tests, not itself."""
    out = []
    for r in tests:
        if r['kind'] == 'test' and not r.get('subtests'):
            out.append((r['legacy']['number'], r['level'], r.get('topics', [])))
        out += [(s['number'], r['level'], s.get('topics', [])) for s in r.get('subtests', [])]
    return out


def resolve_presets(presets: list[dict[str, Any]], tests: list[dict[str, Any]]) -> dict[str, list[str] | None]:
    """Preset id -> sorted test numbers (`schema` for the schema check); None when implementation-defined."""
    by_id = {p['id']: p for p in presets}
    pool = testables(tests)

    def resolve(pid: str) -> set[str] | None:
        p = by_id[pid]
        if p.get('implementation-defined'):
            return None
        if p.get('schema'):
            return {'schema'}
        if 'union' in p:
            return set().union(*(resolve(u) or set() for u in p['union']))
        if 'minus' in p:
            return (resolve(p['minus']['from']) or set()) - (resolve(p['minus']['without']) or set())
        sel = p['select']
        return {n for n, level, topics in pool if level == sel.get('level') or set(topics) & set(sel.get('topics', []))}

    def order(n: str) -> tuple[int, ...]:
        return (0,) if n == 'schema' else tuple(int(x) for x in n.split('.'))

    out: dict[str, list[str] | None] = {}
    for pid in by_id:
        got = resolve(pid)
        if got is not None and not got:
            sys.exit(f'preset {pid} selects no test')
        out[pid] = None if got is None else sorted(got, key=order)
    return out


def render_preset_item(p: dict[str, Any], numbers: list[str] | None, labels: dict[str, str]) -> str:
    def note(text: str, indent: str) -> str:
        return '\n\n' + '\n'.join(indent + '> ' + line for line in text.split('\n')) + '\n'

    if p['group'] == 'subsections':
        return f'- `{p["id"]}`: all tests given in section [sec](#{labels[LEVEL_SECTION[p["select"]["level"]]]})'
    if p['group'] == 'conformance':
        body = p['text'] if 'text' in p else ' + '.join(f'`{u}`' for u in p['union']) + f' (see section [sec](#{p["see"]}))'
        return f'- `{p["id"]}`: {body}' + (note(p['note'], '  ') if 'note' in p else '')
    item = f'- `{p["id"]}`:\n  - Description: {p["description"]}' + (note(p['note'], '    ') if 'note' in p else '')
    if 'minus' in p:
        return item + f'\n  - Set: `{p["minus"]["from"]}` excluding tests from preset `{p["minus"]["without"]}`'
    return item + '\n  - Set:\n' + '\n'.join(f'    - [sec](#{labels[n]})' for n in numbers or [])


def presets_views(tests: list[dict[str, Any]], text: str) -> tuple[str, str]:
    """(tests-04-presets.md with its three lists derived, views/presets.json)."""
    spec = yaml.safe_load((RECORDS / 'presets.yaml').read_text(encoding='utf-8'))
    resolved, labels = resolve_presets(spec['presets'], tests), _labels()
    for group, region in spec['regions'].items():
        items = [render_preset_item(p, resolved[p['id']], labels) for p in spec['presets'] if p['group'] == group]
        text = splice_region(text, region, '\n'.join(items).replace('\n\n\n', '\n\n').rstrip('\n'))
    return text, json.dumps(resolved, indent=2) + '\n'


def render_findings(findings: list[str]) -> str:
    lines = ['# Findings', '', 'What derive noticed in the records and the prose without refusing to derive (to report or correct).', '']
    return '\n'.join(lines + [f'- {f}' for f in findings] + ([] if findings else ['- none'])) + '\n'


def lint_records(tests: list[dict[str, Any]]) -> list[str]:
    """Findings in the records: explanations naming IDs their example lacks; normative sentences restated from hand-written prose."""
    ident = re.compile(r'\b(?:CSAFPID|CSAFGID|EID|ACN|VULN|CVE)-[0-9A-Za-z]+(?:-[0-9A-Za-z]+)*')
    findings = []
    for r in sorted(tests, key=number_key):
        for n, ex in enumerate(r.get('examples', []), 1):
            used = set(ident.findall(ex['json']))
            missing = sorted({tok for e in ex.get('explanation', []) for tok in ident.findall(e)} - used)
            if missing:
                findings.append(f'`{r["legacy"]["number"]}` example {n}: the explanation names {missing}, the example has {sorted(used)}')

    def norm(text: str) -> str:
        return ' '.join(text.split()).lower()

    from_records = {SRC / r['legacy']['file'] for r in tests}  # other files are hand-written, at least in part
    prose = norm(' '.join(p.read_text(encoding='utf-8') for p in sorted(SRC.glob('*.md')) if p not in from_records))
    for r in sorted(tests, key=number_key):
        for sentence in re.split(r'(?<=\.)\s+', ' '.join((r.get('statement') or '').split())):
            if re.search(r'\b(?:SHALL|MUST|SHOULD)\b', sentence) and len(sentence) > 40 and norm(sentence) in prose:
                findings.append(f'`{r["legacy"]["number"]}` restates hand-written prose: "{sentence}"')
    return findings


def views() -> dict[pathlib.Path, str]:
    tests, tables = load_tests(), load_tables()
    out = {SRC / r['legacy']['file']: render_test(r) for r in tests}
    for table in tables.values():
        path = SRC / table['legacy']['file']
        out[path] = splice_region(out.get(path, path.read_text(encoding='utf-8')), table['legacy']['region'], render_table_region(table))
        if any(r.get('derive', {}).get('table') == table['id'] for r in tests):
            out |= derived_fixtures(table)
    out[TESTCASES] = render_testcases(tests, tables)
    presets_md = SRC / 'tests-04-presets.md'
    out[presets_md], out[VIEWS / 'presets.json'] = presets_views(tests, presets_md.read_text(encoding='utf-8'))
    out[VIEWS / 'applicability.md'] = render_applicability(tests)
    out[VIEWS / 'findings.md'] = render_findings(lint_records(tests))
    return out


def known_differences() -> dict[pathlib.Path, str]:
    """Files of the specification tree that the records derive differently on purpose: path -> reason."""
    entries = yaml.safe_load(KNOWN.read_text(encoding='utf-8'))['known'] or []
    return {TARGET / e['file']: e['reason'] for e in entries}


def _write(path: pathlib.Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if not path.exists() or path.read_text(encoding='utf-8') != text:
        path.write_text(text, encoding='utf-8')
        print(f'wrote {path}')


def apply() -> int:
    for path, text in views().items():
        _write(path, text)
    return 0


def write_views() -> int:
    for path, text in views().items():
        if path.is_relative_to(VIEWS):
            _write(path, text)
    return 0


def check() -> int:
    """0 when every derived file equals the tree, except the known differences, and each of those still differs."""
    known, problems, counted = known_differences(), [], {'same': 0, 'known': 0}
    derived = views()
    for path, text in derived.items():
        same = path.exists() and path.read_text(encoding='utf-8') == text
        if path.is_relative_to(VIEWS):
            if not same:
                problems.append(f'stale view: {path.relative_to(ROOT)} (run: make views)')
        elif path in known:
            counted['known'] += 1
            if same:
                problems.append(f'known difference no longer differs, remove it from {KNOWN.relative_to(ROOT)}: {path.relative_to(TARGET)}')
        elif same:
            counted['same'] += 1
        else:
            problems.append(f'differs from the records: {path.relative_to(TARGET)} (see README.md, "When check fails")')
    problems += [f'known difference names a file the records do not derive: {p.relative_to(TARGET)}' for p in sorted(set(known) - set(derived))]
    for problem in problems:
        print(problem)
    print(f'{counted["same"]} derived file(s) identical to {TARGET.name}/, {counted["known"]} known difference(s), {len(problems)} problem(s)')
    return 1 if problems else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('command', choices=['check', 'apply', 'views'])
    parser.add_argument('--target', type=pathlib.Path, default=TARGET, help='the specification tree (default: %(default)s)')
    args = parser.parse_args()
    set_target(args.target)
    return {'check': check, 'apply': apply, 'views': write_views}[args.command]()


if __name__ == '__main__':
    sys.exit(main())
