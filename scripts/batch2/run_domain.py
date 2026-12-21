"""한 영역의 추출 JSON → TSV → 기계 채점 → Lean 판례 파일 → 빌드 → 점수 기록. 저장소 루트에서 실행.

사용: python3 scripts/batch2/run_domain.py <영역> <precedent-kr/세무/대법원 경로>
- docs/<영역>/{cal,val,ho}_extract.json 가운데 있는 것만 처리한다.
- docs/<영역>/review.json이 있으면 정정 전(raw) 점수를 먼저 재고, 정정을 덮어쓴 추출(`*_extract_reviewed.json`)로 TSV·실패 목록·Lean을 만든다.
- 점수는 docs/<영역>/scores.json. 검증용은 cases.json의 opened로 '개봉 이력 없음/있음'을 나눠 센다.
"""
import sys, json, subprocess, pathlib, re, os
dom, pk = sys.argv[1], sys.argv[2]
cfg = json.load(open('docs/batch2/clusters.json', encoding='utf-8'))[dom]
mod = 'VerifiedJudgeKr.' + cfg['module']; ns = 'VJK.' + cfg['module']
D = pathlib.Path('docs') / dom; S = pathlib.Path('scripts') / dom
cases = json.load(open(D / 'cases.json', encoding='utf-8'))
opened = {e['case'] for e in cases['validation'] if e['opened']}
SETS = [('cal', 'calibration', '보정용 판례(2000~2014년 선고 대법원)'), ('val', 'validation', '검증용 판례(2015년 이후 선고, 규칙 고정 후 추출)'),
        ('ho', 'holdout', 'hold-out 판례(2000년 전 선고, 개봉 이력 없음, 규칙 고정 후 추출)')]
def sh(*a, **k):
    r = subprocess.run(a, capture_output=True, text=True, **k)
    if r.returncode: sys.exit(f'{a}\n{r.stdout[-3000:]}\n{r.stderr[-3000:]}')
    return r
def tsv(src, dst, title):
    r = sh('python3', str(S / 'tsv_from_extract.py'), str(src))
    body = '\n'.join(l for l in r.stdout.splitlines() if l.strip() and not l.startswith('#'))
    pathlib.Path(dst).write_text(f'# {cfg["title"]} {title}. scripts/{dom}/tsv_from_extract.py로 기계 변환.\n{body}\n', encoding='utf-8')
    return r.stderr.count('#SKIP')
def score(t, fn, out):
    sh('python3', 'scripts/batch2/mkfail.py', str(t), mod, ns, fn, str(out))
    ids = [l.split('\t')[0] for l in pathlib.Path(t).read_text(encoding='utf-8').splitlines() if l.strip() and not l.startswith('#')]
    fails = {l.split('#')[0].strip() for l in pathlib.Path(out).read_text(encoding='utf-8').splitlines()} - {''}
    return ids, fails
def tally(ids, fails, split):
    d = dict(issues=len(ids), ok=len(ids) - len(fails))
    if split:
        cl = [i for i in ids if i.rsplit('-', 1)[0] not in opened]
        d.update(clean_issues=len(cl), clean_ok=len([i for i in cl if i not in fails]))
    return d
sh('lake', 'build', mod)
scores = {}
have_review = (D / 'review.json').exists()
for short, long_, title in SETS:
    ext = D / f'{short}_extract.json'
    if not ext.exists(): continue
    rec = {}
    if have_review:
        tmp = S / f'.{long_}_raw.tsv'; tsv(ext, tmp, title)
        for fn in ('calibrated', 'literal'):
            ids, fails = score(tmp, fn, S / '.raw_fail.txt'); rec[f'raw_{fn}'] = tally(ids, fails, short == 'val')
        os.unlink(tmp); os.unlink(S / '.raw_fail.txt')
        r = subprocess.run(['python3', 'scripts/batch2/apply_review.py', str(ext), str(D / 'review.json'), pk], capture_output=True, text=True)
        if r.returncode: sys.exit(r.stderr)
        rec['review'] = r.stderr.strip().splitlines()[-1]
        rev = D / f'{short}_extract_reviewed.json'; rev.write_text(r.stdout, encoding='utf-8'); ext = rev
    t = S / f'{long_}.tsv'; rec['skipped'] = tsv(ext, t, title)
    for fn, ff in (('calibrated', f'{long_}_fail.txt'), ('literal', f'{long_}_literal_fail.txt')):
        ids, fails = score(t, fn, S / ff); rec[fn] = tally(ids, fails, short == 'val')
    rec['judgments'] = len(json.load(open(ext, encoding='utf-8')))
    scores[long_] = rec
sh('sh', str(S / 'gen.sh'))
mods = [mod, mod + 'Laws'] + [mod + s for s, l in (('Calibration', 'calibration'), ('Validation', 'validation'), ('Holdout', 'holdout')) if l in scores]
sh('lake', 'build', *mods)
json.dump(scores, open(D / 'scores.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(dom, json.dumps(scores, ensure_ascii=False))
