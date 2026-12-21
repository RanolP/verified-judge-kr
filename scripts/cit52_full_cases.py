"""제87조·제89조 사실관계 표 → Lean theorem 파일.

사용: python -X utf8 scripts/cit52_full_cases.py <calibration|validation|holdout>

입력
  scripts/cit52_<split>.tsv        기존 제52조 표(고정). id, 선고일, 버전, 날짜, 기본 사실, 판례 결론을 여기서 읽는다.
  scripts/cit52_full_<split>.tsv   이 스크립트의 표. 열(탭 구분, '#' 줄은 주석):
    id        기존 표의 id
    rp        RP.Facts 필드(특수관계 사실) 또는 -
    mp        MP.Facts 필드(시가 근거) 또는 -
    expRel    판례의 특수관계 판단: related | notRelated | -
    expPrice  판례의 시가 사실인정(PriceFinding 식) 또는 -
    note      근거 요약
출력
  VerifiedJudgeKr/CIT52/Full<Split>.lean    쟁점마다 theorem. 재현은 이름 그대로, 실패는 `_fails`.
  scripts/cit52_full_<split>_fail.txt       재현하지 못한 theorem 목록(기록용. 규칙은 이 목록을 보고 고치지 않는다).

재현 여부는 Lean이 계산한다: 먼저 `#eval` 파일을 돌려 결과를 읽고, 그 결과대로 theorem을 쓴다.
"""
import pathlib, re, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
split = sys.argv[1]
Split = split.capitalize()
TITLE = {'calibration': '보정용 판례 (2000~2014년 선고)', 'validation': '검증용 판례 (2015년 이후 선고)',
         'holdout': 'hold-out 판례 (개봉 이력 있음)'}[split]

def rows(path, n):
    out = []
    for line in path.read_text(encoding='utf-8').splitlines():
        if not line.strip() or line.startswith('#'):
            continue
        c = line.split('\t')
        if len(c) != n:
            sys.exit(f'{path}: 열 수가 {n}이 아님: {line!r}')
        out.append(c)
    return out

base = {r[0]: r for r in rows(ROOT / f'scripts/cit52_{split}.tsv', 9)}
full = rows(ROOT / f'scripts/cit52_full_{split}.tsv', 6)

def opt(v):
    return 'none' if v == '-' else f'some {v}'

def dates(b, extra):
    """버전·날짜 필드. 표에서 직접 적은 필드는 덮어쓰지 않는다."""
    _, _, L, D, fy, act = b[:6]
    parts = [f'citation := {{ lawBefore := {opt(L)}, decreeBefore := {opt(D)} }}']
    if 'fyStart :=' not in extra:
        parts.append(f'fyStart := {opt(fy)}')
    if 'actDate :=' not in extra:
        parts.append(f'actDate := {opt(act)}')
    return ', '.join(parts)

cases = []
for cid, rp, mp, exp_rel, exp_price, note in full:
    if cid not in base:
        sys.exit(f'{cid}: scripts/cit52_{split}.tsv 에 없는 id')
    b = base[cid]
    kind = re.search(r'kind := (\.\w+)', b[6]).group(1)
    fields = [f'base := {{ {dates(b, b[6])}, {b[6]} }}']
    if rp != '-':
        fields.append(f'rp := some {{ {dates(b, rp)}, {rp} }}')
    if mp != '-':
        fields.append(f'mp := some {{ {dates(b, mp)}, kind := {kind}, {mp} }}')
    checks = []
    if rp != '-' and exp_rel != '-':
        checks += [('rel_literal', f'(«{cid}».rp.map RP.literal) = some RP.Verdict.{exp_rel}'),
                   ('rel_calibrated', f'(«{cid}».rp.map RP.calibrated) = some RP.Verdict.{exp_rel}')]
    if mp != '-' and exp_price != '-':
        checks += [('price_literal', f'(«{cid}».mp.bind MP.literal) = ({exp_price})'),
                   ('price_calibrated', f'(«{cid}».mp.bind MP.calibrated) = ({exp_price})')]
    checks += [('literal', f'literal «{cid}» = Verdict.{b[7]}'),
               ('calibrated', f'calibrated «{cid}» = Verdict.{b[7]}')]
    cases.append(dict(id=cid, date=b[1], note=note, fields=fields, checks=checks, expect=b[7]))

HEAD = ['import VerifiedJudgeKr.CIT52.Full', '', 'namespace VJK.CIT52.Full', f'namespace {Split}', '']
defs = []
for c in cases:
    defs += [f'/-- {c["id"]} (선고 {c["date"]}). {c["note"]} -/',
             f'def «{c["id"]}» : Facts :=', '  { ' + ',\n    '.join(c['fields']) + ' }', '']

probe = ROOT / '.lake' / f'cit52_full_probe_{split}.lean'
probe.parent.mkdir(exist_ok=True)
L = HEAD + defs
for c in cases:
    for name, prop in c['checks']:
        L.append(f'#eval IO.println s!"{c["id"]}\\t{name}\\t{{decide ({prop})}}"')
probe.write_text('\n'.join(L) + f'\n\nend {Split}\nend VJK.CIT52.Full\n', encoding='utf-8')
r = subprocess.run(['lake', 'env', 'lean', str(probe)], cwd=ROOT, capture_output=True, text=True, encoding='utf-8')
res = {}
for line in r.stdout.splitlines():
    p = line.split('\t')
    if len(p) == 3 and p[2] in ('true', 'false'):
        res[(p[0], p[1])] = p[2] == 'true'
missing = [(c['id'], n) for c in cases for n, _ in c['checks'] if (c['id'], n) not in res]
if missing:
    sys.exit(f'Lean 평가 실패: {missing[:5]}\n{r.stdout[-3000:]}\n{r.stderr[-3000:]}')

DOC = ['/-!', f'# 제87조·제89조: {TITLE}', '',
       f'`scripts/cit52_full_{split}.tsv`와 `scripts/cit52_{split}.tsv`에서 `scripts/cit52_full_cases.py`가 생성했다. 직접 고치지 않는다.', '',
       '* `_rel_*`: 특수관계 판단(`RP.literal`, `RP.calibrated`)이 판례의 판단과 같은가.',
       '* `_price_*`: 시가 사실인정(`MP.literal`, `MP.calibrated`)이 판례의 인정과 같은가.',
       '* `_literal`, `_calibrated`: 제87조·제89조 판단을 제52조 규칙에 넣은 결론이 판례 결론과 같은가.',
       '* 재현하지 못한 것은 `_fails`로 끝나고 `≠`를 증명한다.', '-/', '']
L = [HEAD[0], ''] + DOC + HEAD[2:] + defs
fails, tally = [], {}
for c in cases:
    for name, prop in c['checks']:
        ok = res[(c['id'], name)]
        t = tally.setdefault(name, [0, 0]); t[0] += ok; t[1] += 1
        if ok:
            L.append(f'theorem «{c["id"]}_{name}» : {prop} := by decide')
        else:
            lhs, rhs = prop.rsplit(' = ', 1)
            L.append(f'theorem «{c["id"]}_{name}_fails» : {lhs} ≠ {rhs} := by decide')
            fails.append(f'{c["id"]}_{name}')
    L.append('')
L += [f'end {Split}', 'end VJK.CIT52.Full', '']
(ROOT / f'VerifiedJudgeKr/CIT52/Full{Split}.lean').write_text('\n'.join(L), encoding='utf-8')
(ROOT / f'scripts/cit52_full_{split}_fail.txt').write_text(
    f'# {split}: 재현하지 못한 theorem (scripts/cit52_full_cases.py 가 기록)\n' + '\n'.join(fails) + '\n', encoding='utf-8')
print(f'{split}: {len(cases)} issues')
for k in ['rel_literal', 'rel_calibrated', 'price_literal', 'price_calibrated', 'literal', 'calibrated']:
    if k in tally:
        print(f'  {k}: {tally[k][0]}/{tally[k][1]}')
for f in fails:
    print('  fail', f)
