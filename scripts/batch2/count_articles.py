#!/usr/bin/env python3
"""batch2 영역의 '판례로 보정·검증까지 된 현행 조문'을 기계적으로 센다.

조문 하나를 세는 조건(전부):
 1. 영역의 domain.json `current_articles`에 있다(설계 단계에서 현행·규칙 반영·보정용 판례 확인을 주장한 조문).
 2. 보정용 판결 가운데, 참조조문에 그 조문(또는 aliases.json에 적은 구 조문 번호)을 든 판결의 대상 쟁점을
    calibrated가 하나 이상 재현했다.
 3. 검증용(2015년 이후, 규칙 고정 후 추출) 판결 가운데 같은 조건을 채운 것이 하나 이상 있다.
더 엄격한 셈(`counted_clean`)은 3에서 이 작업 전에 한 번도 열지 않은 검증용 판결(cases.json의 opened=false)만 인정한다.
hold-out은 세는 조건에 넣지 않는다(2000년 전 구법이라 현행 조문과의 대응이 약하다).
참조조문은 판결 파일의 `## 참조조문`만 읽는다. 사용: count_articles.py <판결 디렉터리>
"""
import json, os, re, sys, pathlib
PK = pathlib.Path(sys.argv[1])
c = json.load(open('docs/batch2/clusters.json'))
alias = {k: v for k, v in json.load(open("docs/batch2/aliases.json")).items() if not k.startswith("_")}
# 전부개정으로 조문 번호가 바뀐 법령: (전부개정 공포일, 시행일). 같은 번호가 전부개정 전후로 다른 조문일 수 있어
# 인용을 '구법 번호'와 '현행 번호'로 가른다. 현행 조문 번호 그대로는 현행 번호 인용만, aliases.json의 구 번호는 구법 번호 인용만 맞춘다.
RENUM = {'부가가치세법': (20130607, 20130701), '부가가치세법시행령': (20130628, 20130701),
         '지방세법': (20100331, 20110101), '지방세법시행령': (20100920, 20110101),
         '국세징수법': (20201229, 20210101), '국세징수법시행령': (20210216, 20210217),
         '소득세법': (19941222, 19950101), '소득세법시행령': (19941231, 19950101),
         '법인세법': (19981228, 19990101), '법인세법시행령': (19981231, 19990101),
         '상속세및증여세법': (19961230, 19970101), '상속세및증여세법시행령': (19961231, 19970101)}
tok = re.compile(r'(\(\s*현행)|(\))|(구\s*)?([가-힣·ㆍ]+(?:\s[가-힣·ㆍ]+)*?(?:\s(?:시행령|시행규칙))?)(\([^)]*\))?\s*(?=제\d+조)|제(\d+)조(?:의(\d+))?')
dre = re.compile(r'(\d{4})\.\s*(\d{1,2})\.\s*(\d{1,2})\.')
def arts(fn, jdate):
    """참조조문의 인용을 (조문, 'old'|'new'|None) 집합으로 돌려준다. None은 번호가 바뀐 적 없는 법령."""
    t = (PK / fn).read_text(encoding='utf-8')
    s = re.search(r'## 참조조문\n(.*?)\n## ', t, re.S)
    out, cur, ver, hy, saved = set(), None, None, False, None
    def version(name, old, par):
        if name not in RENUM: return None
        prom, eff = RENUM[name]
        if old:
            m = dre.search(par or '')
            if not m: return 'old'
            return 'old' if int(m.group(1)) * 10000 + int(m.group(2)) * 100 + int(m.group(3)) <= prom else 'new'
        return 'new' if jdate >= eff else 'old'
    if s:
        for mm in tok.finditer(s.group(1)):
            if mm.group(1):
                hy, saved = True, (cur, ver)
                if cur in RENUM: ver = 'new'
            elif mm.group(2):
                if hy: hy, (cur, ver) = False, saved
            elif mm.group(4):
                name = re.sub(r'\s+', '', mm.group(4))
                if name.startswith('현행'): name = name[2:]
                if re.search(r'(법|령|규칙|법률)$', name):
                    cur = name
                    ver = ('new' if name in RENUM else None) if hy else version(name, mm.group(3), mm.group(5))
            elif cur and mm.group(6):
                out.add((f"{cur} 제{mm.group(6)}조" + (f"의{mm.group(7)}" if mm.group(7) else ''), ver))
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
total, clean_total, report = [], [], {}
for d in c:
    if not os.path.exists(f'docs/{d}/scores.json'): continue
    cases = json.load(open(f'docs/{d}/cases.json'))
    cur = json.load(open(f'docs/{d}/domain.json'))['current_articles']
    ev = {}
    for a in cur:
        keys = {(norm(a), None), (norm(a), 'new')} | {(norm(x), v) for x in alias.get(a, []) for v in (None, 'old')}
        n = {}
        for part in ('calibration', 'validation'):
            ok = ok_cases(d, part)
            hit = [e for e in cases[part] if e['case'] in ok and arts(e['file'], int(e['date'].replace('-', ''))) & keys]
            n[part] = len(hit)
            if part == 'validation': n['validation_clean'] = sum(1 for e in hit if not e.get('opened'))
        ev[a] = n
        if n['calibration'] and n['validation']: total.append(a)
        if n['calibration'] and n['validation_clean']: clean_total.append(a)
    report[d] = ev
    print(d, {a: f"{n['calibration']}/{n['validation']}({n['validation_clean']})" for a, n in ev.items()})
uniq = sorted(set(total))
uc = sorted(set(clean_total))
print(len(uniq), 'articles counted;', len(uc), 'with unopened validation')
json.dump({'counted': uniq, 'counted_clean': uc, 'evidence': report}, open('docs/batch2/coverage.json', 'w'), ensure_ascii=False, indent=1)
