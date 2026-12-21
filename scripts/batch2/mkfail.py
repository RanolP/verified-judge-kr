"""TSV의 각 쟁점을 Lean으로 평가해 재현 실패 목록을 기계적으로 만든다(사람·에이전트가 고르지 않는다).

사용: python3 scripts/batch2/mkfail.py <tsv> <import 모듈> <namespace> <판단 함수> <실패 목록 출력>
모듈이 먼저 빌드되어 있어야 한다(`lake build <모듈>`). 저장소 루트에서 실행.
"""
import sys, subprocess, pathlib, tempfile, os
tsv, imp, ns, fn, out = sys.argv[1:6]
rows = [l.split('\t') for l in pathlib.Path(tsv).read_text(encoding='utf-8').splitlines() if l.strip() and not l.startswith('#')]
for r in rows:
    if len(r) != 5: sys.exit(f'{tsv}: 열 수가 5가 아님: {r!r}')
src = [f'import {imp}', f'namespace {ns}', 'open Verdict']
src += [f'#eval decide ({fn} ({{ {r[2]} }} : Facts) = {r[3]})' for r in rows]
src += [f'end {ns}']
fd, p = tempfile.mkstemp(suffix='.lean', dir='.'); os.close(fd)
try:
    pathlib.Path(p).write_text('\n'.join(src), encoding='utf-8')
    res = subprocess.run(['lake', 'env', 'lean', p], capture_output=True, text=True)
finally:
    os.unlink(p)
vals = [l.strip() for l in res.stdout.splitlines() if l.strip() in ('true', 'false')]
if res.returncode != 0 or len(vals) != len(rows):
    sys.exit(f'Lean 평가 실패({len(vals)}/{len(rows)}):\n{res.stdout[-3000:]}\n{res.stderr[-2000:]}')
L = [f'# {fn}가 재현하지 못한 쟁점. scripts/batch2/mkfail.py가 기계적으로 만들었다. 주석은 기대 결론과 note 앞부분.']
L += [f'{r[0]} # 기대 {r[3]}; {r[4][:120]}' for r, v in zip(rows, vals) if v == 'false']
pathlib.Path(out).write_text('\n'.join(L) + '\n', encoding='utf-8')
print(f'{tsv} {fn}: {vals.count("true")}/{len(rows)}')
