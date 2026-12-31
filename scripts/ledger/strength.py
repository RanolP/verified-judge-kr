"""증명마다 강도 등급을 매기고, 등급의 재료를 다시 계산해 대조한다.

사용(저장소 루트에서, `lake build` 뒤):
  python3 scripts/ledger/strength.py --write [영역 …]   # Lean 증명 항에서 docs/<영역>/strength_used.tsv를 다시 뽑는다
  python3 scripts/ledger/strength.py --check            # 다시 뽑은 것이 커밋된 것과 같은지, 근거 기록이 맞는지 검사한다(CI)
  python3 scripts/ledger/strength.py --sources [영역 …] # 원문 저장소(PRECEDENT_KR, LEGALIZE_KR)로 근거 인용을 대조한다
  python3 scripts/ledger/strength.py --list <영역>      # 쟁점별 등급과 약점

등급은 사람이 적는 값이 아니라 아래에서 계산하는 값이다. 약점이 하나도 없으면 "튼튼함"이다.

  약점       재료
  판단       증명 항이 실제로 쓰는 Assessments(strength_used.tsv. Lean이 뽑는다)
  법리       doctrines_used의 법리 가운데 독립한 근거(rules.json의 grounds, scope=full)가 없는 것이 있다.
             그 사건 자신과 not_for에 적은 사건은 독립한 근거로 세지 않는다.
  근거없음   doctrines_used도 basis_law도 없다
  목표       목표가 rules.json의 weak_goals에 있고, 법원이 판단한 범위가 바로 그것이라는 확인(goal_matches)이 없다
  미점검     strength.reviewed가 없다

대장(쟁점)의 `strength`: {"reviewed": "2027-01", "goal_matches": "이유", "basis_law": [조문 근거, …]}
  basis_law는 판례 법리 없이 조문만으로 선 증명이 기대는 조문이다. 모양은 아래 grounds의 law 항목과 같다(scope는 뺀다).
대장(전제)의 `disputed`: 증명이 쓰는 Assessments가 상고심에서 다툰 점이면 true, 아니면 false.
rules.json(법리)의 `grounds`: 근거마다 인용이 하나 있어야 한다.
  {"case": "85누968", "quote": "…", "scope": "full|partial", "note": "…", "not_for": ["…"], "file": "대장에 없는 판결이면 precedent-kr 경로"}
  {"law": "민사집행규칙", "article": "제42조", "quote": "…", "scope": …, "file": "legalize-kr 경로", "promulgation": "공포번호"}
  조문 원문의 판을 찾지 못했고 판결문이 조문을 옮겨 적었으면 file·promulgation 대신 "via": "85누968 s12".
"""
import argparse, functools, subprocess, tempfile
import common
from common import *

USED = 'strength_used.tsv'
KINDS = ['판단', '법리', '근거없음', '목표', '미점검']
ARTICLE = re.compile(r'제\s?\d+조(?:의\s?\d+)?')


def used_table(root, area):
    p = root / 'docs' / area / USED
    if not p.exists():
        return {}
    rows = [ln.split('\t') for ln in p.read_text(encoding='utf-8').splitlines()[1:]]
    return {r[0]: r[1].split() for r in rows}


def independent(ground, case):
    return ground.get('scope') == 'full' and ground.get('case') != case and case not in ground.get('not_for', [])


def weaknesses(case, it, rules, used):
    """증명된 쟁점의 약점 목록. `used`는 증명 항이 쓰는 전제 이름들(없으면 None)."""
    s, out = it.get('strength') or {}, []
    if used is None or any(u[0] == 'a' for u in used):
        out.append('판단')
    ds = it.get('doctrines_used') or []
    if any(not any(independent(g, case) for g in rules['doctrines'][d].get('grounds', [])) for d in ds):
        out.append('법리')
    if not ds and not s.get('basis_law'):
        out.append('근거없음')
    if it['goal'] in rules.get('weak_goals', []) and not s.get('goal_matches'):
        out.append('목표')
    if not s.get('reviewed'):
        out.append('미점검')
    return out


# ── Lean에서 뽑기 ────────────────────────────────────────────
def area_list(only=()):
    man = load_json(ROOT / 'docs' / 'ledger_areas.json')
    return [a for a in ['cit52'] + man['order'] if not only or a in only]


def extract(areas):
    """{영역: {쟁점: (전제 이름들, 닿는 규칙의 주석)}}"""
    with tempfile.TemporaryDirectory() as td:
        out = pathlib.Path(td) / 'strength.txt'
        run = subprocess.run(['lake', 'env', 'lean', 'scripts/ledger/Strength.lean'], cwd=ROOT,
                             env=dict(os.environ, VJK_STRENGTH_OUT=str(out)), capture_output=True, text=True)
        if run.returncode or not out.exists():
            sys.exit('Strength.lean 실패\n' + (run.stdout + run.stderr)[:3000])
        proofs, docs = {}, {}
        for ln in out.read_text(encoding='utf-8').splitlines():
            x = ln.split('\t')
            if x[0] == 'P':
                proofs[x[1]] = (sorted(filter(None, x[2].split(',')), key=lambda n: (n[0] == 'a', int(n[1:]))),
                                x[3].split(','))
            else:
                docs[x[1]] = x[2]
    res = {}
    for area in areas:
        rules = load_json(ROOT / 'docs' / area / 'rules.json')
        for lp in sorted((ROOT / 'docs' / area / 'ledger').glob('*.json')):
            led = load_json(lp)
            for it in led['issues']:
                if it['status'] != 'proved':
                    continue
                ns = 'I' + romanize(it['id'][len(led['case']) + 1:])
                name = f'{rules["lean_ns"]}.Cases.{led["module"]}.{ns}.holding'
                if name not in proofs:
                    sys.exit(f'{area} {it["id"]}: {name}이 빌드에 없다(lake build를 먼저 한다)')
                used, consts = proofs[name]
                res.setdefault(area, {})[it['id']] = (used, ' '.join(docs[c] for c in consts if c in docs))
    return res


def table(rows):
    return '쟁점\t증명이 쓰는 전제\n' + ''.join(f'{i}\t{" ".join(rows[i][0])}\n' for i in sorted(rows))


# ── 근거 기록 검사 ───────────────────────────────────────────
def squash(t):
    """띄어쓰기와 글자 모양 차이(가운뎃점, 따옴표)를 없앤다."""
    t = re.sub(r'<br\s*/?>|\s+', '', t).replace('ㆍ', '·').replace('․', '·').replace('‧', '·')
    return re.sub('[“”„]', '"', re.sub('[‘’`]', "'", t))


@functools.lru_cache(None)
def ledger_text():
    """대장에 있는 판결의 문장. {사건번호: {문장 번호: 글}} (대법원 등 그 대장의 본 판결 문장만)"""
    out = {}
    for lp in sorted((ROOT / 'docs').glob('*/ledger/*.json')):
        led = load_json(lp)
        out.setdefault(led['case'], {}).update({s['id']: s['text'] for s in led['sentences'] if s['id'][0] in 'sm'})
    return out


def ground_error(g, basis=False):
    if basis and 'law' not in g:
        return 'basis_law에는 law·article이 있어야 함'
    if not basis and g.get('scope') not in ('full', 'partial'):
        return 'scope는 full이나 partial'
    if not g.get('quote', '').strip():
        return 'quote 없음'
    if len(squash(g['quote'])) < 8:
        return 'quote가 너무 짧음'
    led = ledger_text()
    if 'case' in g:
        if g['case'] in led:
            if not any(squash(g['quote']) in squash(t) for t in led[g['case']].values()):
                return f'대장의 {g["case"]} 문장에 quote가 없음'
        elif not g.get('file', '').endswith('.md'):
            return f'{g["case"]}은 대장에 없으므로 file(precedent-kr 경로)이 있어야 함'
        return None
    if 'law' not in g or not ARTICLE.search(g.get('article', '')):
        return 'case나 law·article이 있어야 함'
    if 'via' in g:
        case, _, sid = g['via'].partition(' ')
        if squash(g['quote']) not in squash(led.get(case, {}).get(sid, '')):
            return f'대장의 {g["via"]} 문장에 quote가 없음'
    elif not g.get('file') or not g.get('promulgation'):
        return '조문 근거에는 file·promulgation이나 via가 있어야 함'
    return None


def check_records(areas, data):
    """근거 기록의 흠 목록."""
    bad = []
    for area in areas:
        rules = load_json(ROOT / 'docs' / area / 'rules.json')
        for d, v in rules['doctrines'].items():
            for g in v.get('grounds', []):
                if e := ground_error(g):
                    bad.append(f'{area} 법리 {d}: {e}')
        for lp in sorted((ROOT / 'docs' / area / 'ledger').glob('*.json')):
            for it in load_json(lp)['issues']:
                if it['status'] != 'proved' or not (it.get('strength') or {}).get('reviewed'):
                    continue
                used, text = data[area][it['id']]
                where = f'{area} {it["id"]}'
                for p in it.get('assessments') or []:
                    if p['name'] in used and not isinstance(p.get('disputed'), bool):
                        bad.append(f'{where}: 쓰인 판단 {p["name"]}에 disputed가 없음')
                for d in it.get('doctrines_used') or []:
                    v = rules['doctrines'][d]
                    marks = [f'[법리 {d}'] + v['sources'] + [g['case'] for g in v.get('grounds', []) if 'case' in g]
                    if not any(m in text for m in marks):
                        bad.append(f'{where}: 증명이 닿는 규칙의 주석에 법리 {d}의 표시나 출처가 없음')
                for b in (it['strength'].get('basis_law') or []):
                    if e := ground_error(b, basis=True):
                        bad.append(f'{where} basis_law: {e}')
                    elif squash(ARTICLE.search(b['article'])[0]) not in squash(text):
                        bad.append(f'{where}: 증명이 닿는 규칙의 주석에 {b["article"]}가 없음')
    return bad


def check_sources(areas):
    """원문 저장소로 근거 인용을 대조한다. (본 수, 흠 목록)"""
    lk = pathlib.Path(os.environ.get('LEGALIZE_KR', '/home/user/legalize-kr/legalize-kr'))
    git = lambda *a: subprocess.run(['git', '-C', str(lk), *a], capture_output=True, text=True).stdout

    @functools.lru_cache(None)
    def law_versions(path):
        out = {}
        for c in git('log', '--format=%H', '--', path).split():
            t = git('show', f'{c}:{path}')
            if m := re.search(r"^공포번호:\s*'?0*(\d+)", t, re.M):
                out.setdefault(m[1], []).append(squash(t))
        return out

    def records(area):
        for d, v in load_json(ROOT / 'docs' / area / 'rules.json')['doctrines'].items():
            yield from ((f'법리 {d}', g) for g in v.get('grounds', []))
        for lp in sorted((ROOT / 'docs' / area / 'ledger').glob('*.json')):
            for it in load_json(lp)['issues']:
                yield from ((it['id'], g) for g in (it.get('strength') or {}).get('basis_law') or [])

    n, bad = 0, []
    for area in areas:
        for where, g in records(area):
            q = squash(g.get('quote', ''))
            if 'case' in g and g.get('file'):
                p = PK / g['file']
                ok = p.exists() and g['case'] in p.name and q in squash(p.read_text(encoding='utf-8'))
            elif 'law' in g and 'via' not in g:
                ok = any(q in t for t in law_versions(g.get('file', '')).get(str(g.get('promulgation', '')).lstrip('0'), []))
            else:
                continue
            n += 1
            if not ok:
                bad.append(f'{area} {where}: 원문에서 quote를 못 찾음 {g.get("file")} {g.get("promulgation", "")}')
    return n, bad


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    mode = ap.add_mutually_exclusive_group(required=True)
    for m in ('write', 'check', 'sources', 'list'):
        mode.add_argument(f'--{m}', action='store_true')
    ap.add_argument('areas', nargs='*')
    args = ap.parse_args()
    areas = area_list(args.areas)
    if args.sources:
        n, bad = check_sources(areas)
        print(f'원문과 대조한 근거 {n}개, 못 찾음 {len(bad)}개', *bad, sep='\n')
        sys.exit(bool(bad))
    if args.list:
        for area in areas:
            rules, used = load_json(ROOT / 'docs' / area / 'rules.json'), used_table(ROOT, area)
            for lp in sorted((ROOT / 'docs' / area / 'ledger').glob('*.json')):
                led = load_json(lp)
                for it in led['issues']:
                    if it['status'] == 'proved':
                        w = weaknesses(led['case'], it, rules, used.get(it['id']))
                        print(area, it['id'], ' '.join(w) or '튼튼함', sep='\t')
        return
    data = extract(areas)
    if args.write:
        for area in areas:
            (ROOT / 'docs' / area / USED).write_text(table(data.get(area, {})), encoding='utf-8')
        print(f'{len(areas)}개 영역, 증명 {sum(map(len, data.values()))}건')
        return
    bad = [f'{a}: {USED}가 증명과 다름(--write로 다시 만든다)' for a in areas
           if not (ROOT / 'docs' / a / USED).exists()
           or (ROOT / 'docs' / a / USED).read_text(encoding='utf-8') != table(data.get(a, {}))]
    bad += check_records(areas, data)
    print(f'증명 {sum(map(len, data.values()))}건 검사, 흠 {len(bad)}개', *bad, sep='\n')
    sys.exit(bool(bad))


if __name__ == '__main__':
    main()
