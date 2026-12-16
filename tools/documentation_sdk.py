"""Offline, deterministic documentation SDK. Evidence is supplied, not authenticated."""
import argparse
import json
from pathlib import Path, PurePosixPath
import re
import subprocess
import xml.etree.ElementTree as ET
from xml.sax.saxutils import escape

VERSION = 2
INPUT = 'docs/automation/evidence.json'
STATUS = 'docs/automation/project-status.json'
GRAPH = 'docs/automation/dependencies.md'
INDEX = 'docs/automation/script-index.md'
SVG = 'assets/generated/progress.svg'
STATES = {'REMOTE_VERIFIED', 'LOCAL_TESTED', 'FAILED', 'PENDING', 'BLOCKED', 'NOT_RUN'}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def pairs(items):
    result = {}
    for key, value in items:
        require(key not in result, 'duplicate JSON key: ' + key)
        result[key] = value
    return result


def read_registry(root):
    with (root / INPUT).open('rb') as stream:
        raw = stream.read(131073)
    require(len(raw) <= 131072, 'registry too large')
    return json.loads(raw.decode('utf-8'), object_pairs_hook=pairs)


def identifier(value):
    return isinstance(value, str) and re.fullmatch(r'[a-z][a-z0-9_-]{0,47}', value) is not None


def label(value):
    return isinstance(value, str) and re.fullmatch(r'[A-Za-z0-9 /._:+()-]{1,100}', value) is not None


def order_gates(gates):
    require(isinstance(gates, list) and 1 <= len(gates) <= 100, 'invalid gates')
    graph = {}
    for gate in gates:
        require(isinstance(gate, dict) and set(gate) == {'id', 'label', 'requires'}, 'invalid gate fields')
        key = gate['id']
        require(identifier(key) and key not in graph and label(gate['label']), 'invalid gate identity')
        deps = gate['requires']
        require(isinstance(deps, list) and all(identifier(d) for d in deps) and len(set(deps)) == len(deps), 'invalid dependencies')
        graph[key] = set(deps)
    require(all(deps <= graph.keys() for deps in graph.values()), 'unknown dependency')
    result = []
    while graph:
        ready = sorted(key for key, deps in graph.items() if not deps)
        require(ready, 'dependency cycle')
        result.extend(ready)
        for key in ready:
            del graph[key]
        for deps in graph.values():
            deps.difference_update(ready)
    return result


def validate(data):
    require(isinstance(data, dict) and set(data) == {'schema_version', 'repository', 'snapshot_commit', 'phase_total', 'phase_counts', 'primary_evidence', 'evidence', 'gates'}, 'invalid registry fields')
    require(type(data['schema_version']) is int and data['schema_version'] == VERSION, 'invalid schema version')
    repo = data['repository']
    require(isinstance(repo, str) and re.fullmatch(r'[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+', repo), 'invalid repository')
    require(isinstance(data['snapshot_commit'], str) and re.fullmatch(r'[0-9a-f]{40}', data['snapshot_commit']), 'invalid snapshot SHA')
    total, counts = data['phase_total'], data['phase_counts']
    require(type(total) is int and 1 <= total <= 10000, 'invalid phase total')
    if counts is not None:
        require(isinstance(counts, dict) and set(counts) == {'local_scope', 'prototype', 'open', 'pass'}, 'invalid phase counts')
        require(all(type(v) is int and v >= 0 for v in counts.values()) and sum(counts.values()) == total, 'phase count mismatch')
    records = data['evidence']
    require(isinstance(records, list) and 1 <= len(records) <= 200, 'invalid evidence list')
    seen = set()
    for item in records:
        require(isinstance(item, dict) and set(item) == {'id', 'label', 'commit', 'state', 'url', 'passed', 'failed', 'unit'}, 'invalid evidence fields')
        require(identifier(item['id']) and item['id'] not in seen and label(item['label']), 'invalid evidence identity')
        seen.add(item['id'])
        require(isinstance(item['commit'], str) and re.fullmatch(r'[0-9a-f]{40}', item['commit']), 'invalid evidence SHA')
        require(isinstance(item['state'], str) and item['state'] in STATES and item['unit'] in ('jobs', 'tests'), 'invalid evidence state or unit')
        require(isinstance(item['url'], str) and re.fullmatch(r'https://github\.com/' + re.escape(repo) + r'/(?:actions/runs/[1-9][0-9]*|pull/[1-9][0-9]*#issuecomment-[1-9][0-9]*)', item['url']), 'invalid receipt URL')
        for key in ('passed', 'failed'):
            require(item[key] is None or type(item[key]) is int and item[key] >= 0, 'invalid evidence count')
        if item['state'] in ('REMOTE_VERIFIED', 'LOCAL_TESTED'):
            require(type(item['passed']) is int and item['passed'] > 0 and item['failed'] == 0, 'invalid passing receipt')
    require(isinstance(data['primary_evidence'], str) and data['primary_evidence'] in seen, 'unknown primary receipt')
    order_gates(data['gates'])
    return data


def tracked(root):
    raw = subprocess.check_output(['git', 'ls-files', '-z'], cwd=root)
    return sorted(set(raw.decode('utf-8').rstrip('\0').split('\0')) - {''})


def script_paths(paths):
    return sorted(p for p in paths if PurePosixPath(p).suffix in {'.py', '.dart', '.js', '.mjs', '.sh', '.ps1', '.c', '.cpp', '.rs'} or p.startswith('.github/workflows/') and PurePosixPath(p).suffix in {'.yml', '.yaml'})


def generate(data, paths):
    validate(data)
    primary = next(item for item in data['evidence'] if item['id'] == data['primary_evidence'])
    status = {**data, 'gate_order': order_gates(data['gates']), 'script_count': len(script_paths(paths)), 'receipt_policy': 'Recorded observations only; not live CI or release acceptance'}
    graph = ['# Dependency DAG / Abhaengigkeiten', '', 'Planned gates, not an execution schedule.', '', '```mermaid', 'flowchart TD']
    for g in sorted(data['gates'], key=lambda x: x['id']):
        graph.append(f'  n_{g["id"]}["{g["label"]}"]')
    for g in sorted(data['gates'], key=lambda x: x['id']):
        for dep in sorted(g['requires']):
            graph.append(f'  n_{dep} --> n_{g["id"]}')
    graph += ['```', '']
    index = ['# Script index / Skriptindex', '', 'Tracked source and workflow files; listing is not execution approval.', '']
    index += [f'- [{p}](../../{p})' for p in script_paths(paths)]
    index.append('')
    count = primary['passed']
    failed = primary['failed']
    detail = f'{count}/{count + failed} {primary["unit"]}' if count is not None and failed is not None else 'No complete count'
    color = '#79E2C4' if primary['state'] in ('REMOTE_VERIFIED', 'LOCAL_TESTED') else '#EBCB85'
    svg = ('<svg xmlns="http://www.w3.org/2000/svg" width="720" height="132" viewBox="0 0 720 132" role="img" aria-labelledby="t d">\n'
           f'<title id="t">{escape(data["repository"])} evidence snapshot</title><desc id="d">Recorded {escape(primary["label"])}; not live CI or phase completion.</desc>\n'
           '<rect x="1" y="1" width="718" height="130" rx="14" fill="#080D26" stroke="#464E7C"/>\n'
           f'<text x="24" y="29" fill="#C4CFEF" font-family="sans-serif" font-size="14">{escape(primary["label"])}</text>\n'
           f'<text x="24" y="64" fill="{color}" font-family="sans-serif" font-size="23" font-weight="bold">{primary["state"]} | {detail}</text>\n'
           f'<text x="24" y="94" fill="#E8EBFF" font-family="monospace" font-size="13">Receipt {primary["commit"][:12]} | {data["phase_total"]} planned phases</text>\n'
           '<text x="24" y="116" fill="#C4CFEF" font-family="sans-serif" font-size="12">Historical evidence; no release or phase completion claim.</text></svg>\n')
    return {STATUS: json.dumps(status, indent=2, sort_keys=True) + '\n', GRAPH: '\n'.join(graph), INDEX: '\n'.join(index), SVG: svg}


def audit(root, paths, docs):
    known = set(paths)
    for name in docs:
        require(name in known, 'untracked documentation: ' + name)
        content = (root / name).read_text(encoding='utf-8')
        content = re.sub(r'(?ms)^```.*?^```[^\n]*', '', content)
        for target in re.findall(r'\]\(([^)\s]+)\)', content):
            if target.startswith(('https://', 'http://', 'mailto:', '#')):
                continue
            resolved = (root / name).parent / target.split('#', 1)[0]
            relative = resolved.resolve().relative_to(root.resolve()).as_posix()
            require(relative in known or any(p.startswith(relative + '/') for p in known), 'missing link: ' + name + ' -> ' + target)
    for name in paths:
        if name.startswith('assets/') and name.endswith('.svg'):
            tree = ET.parse(root / name)
            require(tree.getroot().tag == '{http://www.w3.org/2000/svg}svg', 'invalid SVG root: ' + name)
            if name == SVG:
                for node in tree.iter():
                    require(node.tag.rsplit('}', 1)[-1] in {'svg', 'title', 'desc', 'rect', 'text'}, 'unsafe generated SVG element')
                    require(not any(k.lower().startswith('on') or k.rsplit('}', 1)[-1] in {'href', 'style'} for k in node.attrib), 'unsafe generated SVG attribute')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['generate', 'check'])
    parser.add_argument('--root', type=Path, default=Path.cwd())
    args = parser.parse_args()
    root = args.root.resolve()
    try:
        paths = tracked(root)
        outputs = generate(read_registry(root), paths)
        for name, value in outputs.items():
            target = root / name
            if args.mode == 'generate':
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(value, encoding='utf-8', newline='\n')
            else:
                require(target.read_bytes() == value.encode('utf-8'), 'stale generated file: ' + name)
        if args.mode == 'check':
            audit(root, paths, ['README.md', 'docs/automation/README.md', GRAPH, INDEX])
        print('Documentation ' + args.mode + ': OK')
    except (OSError, ValueError, TypeError, KeyError, ET.ParseError, subprocess.SubprocessError) as error:
        parser.exit(1, str(error) + '\n')


if __name__ == '__main__':
    main()
