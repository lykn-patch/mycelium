#!/usr/bin/env python3
"""Verify retained source bytes, complete splits, historical dates and source scope."""
from pathlib import Path
import datetime as dt
import hashlib
import json
import subprocess

PLANNING = Path(__file__).resolve().parents[4]
SOURCE = PLANNING.parent.parent
MANIFEST = Path(__file__).with_name('migration-manifest.json')

def git(root, *args):
    return subprocess.check_output(['git', '-C', str(root), *args], text=True).strip()

def digest(data):
    return hashlib.sha256(data).hexdigest()

def require(condition, detail):
    if not condition:
        raise RuntimeError(detail)

data = json.loads(MANIFEST.read_text())
for source in data['sources']:
    chunks = []
    covered = []
    for frag in sorted(source['fragments'], key=lambda f: f['source_start']):
        target = PLANNING / frag['target']
        lines = target.read_bytes().splitlines(keepends=True)
        chunk = b''.join(lines[frag['target_start'] - 1:frag['target_end']])
        require(digest(chunk) == frag['sha256'], f'Changed excerpt: {target}')
        require(len(chunk.splitlines()) == frag['source_end'] - frag['source_start'] + 1,
                f'Wrong line extent: {target}')
        chunks.append(chunk)
        covered.extend(range(frag['source_start'], frag['source_end'] + 1))
    require(covered == list(range(1, source['line_count'] + 1)),
            f'Incomplete/overlapping split: {source["path"]}')
    require(digest(b''.join(chunks)) == source['sha256'], f'Source reconstruction failed: {source["path"]}')
    if source['kind'] == 'git-tracked':
        blob = subprocess.check_output(['git', '-C', str(SOURCE), 'show',
                                        f'{source["commit"]}:{source["path"]}'])
        require(digest(blob) == source['sha256'], f'Original Git source changed: {source["path"]}')
    original = SOURCE / source['path']
    if original.exists():
        require(digest(original.read_bytes()) == source['sha256'], f'Original drift: {original}')
        if source['kind'] == 'ignored-workbench':
            require(original.stat().st_mtime_ns == source['mtime_ns'], f'Original mtime drift: {original}')
    require(not original.exists(), f'Old planning source has not been retired: {original}')

for path, expected in data['outputs'].items():
    require(digest((PLANNING / path).read_bytes()) == expected['sha256'], f'Changed historical output: {path}')
    dates = git(PLANNING, 'log', '--diff-filter=A', '--format=%aI%n%cI', '--', path).splitlines()
    require(len(dates) == 2, f'Expected one creation commit: {path}')
    require(dt.datetime.fromisoformat(dates[0]) == dt.datetime.fromisoformat(expected['author_date']),
            f'Wrong author date: {path}')
    require(dt.datetime.fromisoformat(dates[1]) == dt.datetime.fromisoformat(expected['date']),
            f'Wrong commit date: {path}')

common = subprocess.run(['git', '-C', str(PLANNING), 'merge-base', 'HEAD', data['source_main']],
                        capture_output=True)
require(common.returncode == 1, 'Planning history must be orphaned from source history')
require(git(PLANNING, 'branch', '--show-current') == 'planning', 'Wrong planning branch')
require(not git(PLANNING, 'status', '--porcelain', '--untracked-files=no'), 'Planning has tracked changes')
allowed = {s['path'] for s in data['sources'] if s['kind'] == 'git-tracked'} | {'AGENTS.md', '.gitignore'}
changed = set(git(SOURCE, 'diff', '--name-only', data['source_main']).splitlines())
require(changed <= allowed, f'Unexpected source changes: {changed - allowed}')
for path in sorted(changed - {'AGENTS.md', '.gitignore'}):
    require(not (SOURCE / path).exists(), f'Old planning source still present: {path}')
before_refs = {line.split()[1]: line.split()[0] for line in data['source_refs'].splitlines()}
after_refs = {line.split()[1]: line.split()[0] for line in git(SOURCE, 'show-ref').splitlines()}
for ref, revision in before_refs.items():
    # Codex owns transient checkpoint refs; they are not user branches/stashes.
    protected = ref.startswith(('refs/heads/', 'refs/remotes/', 'refs/tags/')) or ref == 'refs/stash'
    if protected and ref != 'refs/heads/main':
        require(after_refs.get(ref) == revision, f'Protected ref changed: {ref}')
print(f'PASS: {len(data["sources"])} source records reconstruct byte-for-byte with complete, non-overlapping coverage')
print(f'PASS: {len(data["outputs"])} historical outputs have exact content and original author/committer dates')
print('PASS: orphan planning branch; source changes limited to migration paths and planning routing')
print('PASS: all old input files retired; pre-existing branches/remotes/tags/stash preserved except intentionally advanced main')
print('LIMIT: structural self-checks do not establish historical implementation acceptance or current Lykn behavior')
