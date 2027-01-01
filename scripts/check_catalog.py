"""Build the data guide from the Git index and validate local navigation links."""
import argparse
import os
from pathlib import Path
import re
import subprocess
from itertools import groupby

os.chdir(Path(__file__).resolve().parents[1])
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--write', action='store_true', help='regenerate data/README.md')
args = parser.parse_args()
files = sorted(subprocess.check_output(['git', 'ls-files', '-z']).decode().strip('\0').split('\0'))
guide = Path('data/README.md')
outputs = [f for f in files if f.startswith('data/') and f != str(guide)]
reports = {}
for f in files:
    match = re.match(r'predictions/RESULT_[0-9-]+_(p\d+)(?:_|[.])', f)
    if match:
        reports[match[1]] = f

manifest = Path('MANIFEST.md').read_text()
lines = ['# Data inventory', '',
         f'{len(outputs)} tracked files grouped by topic. Report links identify related experiments. '
         'For available generation commands see [computation records](../MANIFEST.md).',
         '', '**Exclude the G = 97 run** from analysis. Use the [corrected G = 98 output](issue49/c5walk_C_1.25e9.txt). '
         'The [P52 report](../predictions/RESULT_2026-12-30_p52_issue49.md) explains the sampling error.',
         '', 'After staging data changes run `python3 scripts/check_catalog.py --write` from the repository root and stage this guide.', '']
for topic, group in groupby(outputs, lambda f: f.split('/')[1]):
    rows = list(group)
    lines += [f'## [{topic}](../code/{topic}/) · {len(rows)} files', '',
              '| File | Related record |', '|---|---|']
    for f in rows:
        match = re.search(r'/(p\d+)(?:/|_|x/)', f)
        key = 'p52' if topic == 'issue49' else match[1] if match else ''
        record = f'[{key.upper()}](../{reports[key]})' if key in reports else '—'
        if not key or key not in reports:
            if f in manifest or f.rsplit('/', 1)[0] + '/*' in manifest:
                record = '[Computation records](../MANIFEST.md)'
            elif topic == 'feeding':
                record = '[Three-form argument](../theory/fed_squares_ggpy.md)'
            elif topic == 'orbit':
                record = '[Early census](../predictions/RESULT_2026-12-21_orbit1e12.md)'
            elif topic == 'race':
                record = '[Race background](../theory/orbit_gap_dynamics.md)'
        if '/shadow/' in f:
            record = '[Exploratory replay](../theory/orbit_tail.md)'
        if 'BUGGY' in f:
            record = '**Excluded** · ' + record
        lines.append(f'| [{f.split("/", 2)[2]}]({f[5:]}) | {record} |')
    lines.append('')
content = '\n'.join(lines)
if args.write:
    guide.write_text(content)
elif guide.read_text() != content:
    raise SystemExit('Stale inventory. Stage data changes and run python3 scripts/check_catalog.py --write')

targets = set(files)
for f in files:
    targets.update(map(str, Path(f).parents))
pages = [Path(f) for f in files if Path(f).name == 'README.md'] + [Path('MANIFEST.md')]
errors = []
for page in pages:
    for link in re.findall(r'\]\(([^)]+)\)', page.read_text()):
        path = link.split('#')[0]
        if path and '://' not in path and os.path.normpath(page.parent / path) not in targets:
            errors.append(f'{page} -> {link}')
if errors:
    raise SystemExit('\n'.join(errors))
print(f'{len(outputs)} data files catalogued. Local inline links checked in {len(pages)} guides.')
