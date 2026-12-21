"""TSV의 각 쟁점에 대해 calibrated·literal 결과를 계산해 실패 목록을 만든다(Lean `#eval`).

사용: python3 -X utf8 scripts/pit_onehouse/eval.py <tsv> [--write <calibrated 실패 파일> <literal 실패 파일>]
실패 목록은 기록일 뿐이다. 규칙을 고정한 뒤에는 이 목록을 보고 규칙을 고치지 않는다.
"""
import sys, subprocess, pathlib, tempfile, re
tsv = sys.argv[1]
rows = [l.split('\t') for l in pathlib.Path(tsv).read_text(encoding='utf-8').splitlines() if l.strip() and not l.startswith('#')]
src = ['import VerifiedJudgeKr.PIT.OneHouse.Statute', 'open VJK.PIT.OneHouse', 'open VJK.PIT.OneHouse.Verdict']
for r in rows:
    src.append(f'#eval IO.println s!"{r[0]}\\t{{repr (calibrated {{ {r[2]} }})}}\\t{{repr (literal {{ {r[2]} }})}}"')
p = pathlib.Path(tempfile.mkdtemp()) / 'Eval.lean'
p.write_text('\n'.join(src), encoding='utf-8')
out = subprocess.run(['lake', 'env', 'lean', str(p)], capture_output=True, text=True)
if out.returncode != 0:
    sys.exit(out.stdout + out.stderr)
res = {}
for l in out.stdout.splitlines():
    c = l.split('\t')
    if len(c) == 3:
        res[c[0]] = (c[1].split('.')[-1], c[2].split('.')[-1])
cf, lf = [], []
for r in rows:
    c, l = res[r[0]]
    if c != r[3]: cf.append(f'{r[0]}\t# 기대 {r[3]}, 결과 {c}')
    if l != r[3]: lf.append(f'{r[0]}\t# 기대 {r[3]}, 결과 {l}')
print(f'{tsv}: {len(rows)} issues, calibrated {len(rows)-len(cf)}, literal {len(rows)-len(lf)}')
print('calibrated fail:', *cf, sep='\n  ')
print('literal fail:', *lf, sep='\n  ')
if '--write' in sys.argv:
    i = sys.argv.index('--write')
    pathlib.Path(sys.argv[i+1]).write_text('\n'.join(cf) + ('\n' if cf else ''), encoding='utf-8')
    pathlib.Path(sys.argv[i+2]).write_text('\n'.join(lf) + ('\n' if lf else ''), encoding='utf-8')
