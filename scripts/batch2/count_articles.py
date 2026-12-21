#!/usr/bin/env python3
"""batch2 영역의 '판례로 보정·검증까지 된 현행 조문'을 기계적으로 센다.

조문 하나를 세는 조건(전부):
 1. 영역의 domain.json `current_articles`에 있다(설계 단계에서 현행·규칙 반영·보정용 판례 확인을 주장한 조문).
 2. 보정용 판결 가운데, 참조조문에 그 조문(또는 aliases.json에 적은 구 조문 번호)을 든 판결의 대상 쟁점을
    calibrated가 하나 이상 재현했다.
 3. 검증용(2015년 이후, 규칙 고정 후 추출) 판결 가운데 같은 조건을 채운 것이 하나 이상 있다.
hold-out은 세는 조건에 넣지 않는다(2000년 전 구법이라 현행 조문과의 대응이 약하다).
참조조문은 판결 파일의 `## 참조조문`만 읽는다. 사용: count_articles.py <판결 디렉터리>
"""
import json, os, re, sys, pathlib
PK = pathlib.Path(sys.argv[1])
c = json.load(open('docs/batch2/clusters.json'))
alias = {k: v for k, v in json.load(open("docs/batch2/aliases.json")).items() if not k.startswith("_")}
tok = re.compile(r'(?:구\s*)?([가-힣·ㆍ]+(?:\s[가-힣·ㆍ]+)*?(?:\s(?:시행령|시행규칙))?)(?:\([^)]*\))?\s*(?=제\d+조)|제(\d+)조(?:의(\d+))?')
def arts(fn):
    t = (PK / fn).read_text(encoding='utf-8')
    s = re.search(r'## 참조조문\n(.*?)\n## ', t, re.S)
    out, cur = set(), None
    if s:
        for mm in tok.finditer(s.group(1)):
            if mm.group(1):
                name = re.sub(r'\s+', '', mm.group(1))
                if re.search(r'(법|령|규칙|법률)$', name): cur = name
            elif cur:
                out.add(f"{cur} 제{mm.group(2)}조" + (f"의{mm.group(3)}" if mm.group(3) else ''))
    return out
def norm(a):
    law, art = a.rsplit(' ', 1)
    return law.replace(' ', '') + ' ' + art
def ok_cases(d, part):
    p = f'scripts/{d}/{part}.tsv'
    if not os.path.exists(p): return set()
    fail = set()
    fp = f'scripts/{d}/{part}_fail.txt'
    if os.path.exists(fp):
        fail = {l.split()[0] for l in open(fp) if l.strip() and not l.startswith('#')}
    ids = [l.split('\t')[0] for l in open(p) if l.strip() and not l.startswith('#')]
    return {i.rsplit('-', 1)[0] for i in ids if i not in fail}
total, report = [], {}
for d in c:
    if not os.path.exists(f'docs/{d}/scores.json'): continue
    cases = json.load(open(f'docs/{d}/cases.json'))
    cur = json.load(open(f'docs/{d}/domain.json'))['current_articles']
    ev = {}
    for a in cur:
        keys = {norm(a)} | {norm(x) for x in alias.get(a, [])}
        n = {}
        for part in ('calibration', 'validation'):
            ok = ok_cases(d, part)
            n[part] = sum(1 for e in cases[part] if e['case'] in ok and arts(e['file']) & keys)
        ev[a] = n
        if n['calibration'] and n['validation']: total.append(a)
    report[d] = ev
    print(d, {a: f"{n['calibration']}/{n['validation']}" for a, n in ev.items()})
uniq = sorted(set(total))
print(len(uniq), 'articles counted')
json.dump({'counted': uniq, 'evidence': report}, open('docs/batch2/coverage.json', 'w'), ensure_ascii=False, indent=1)
