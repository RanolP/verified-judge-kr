"""조문군(cluster)으로 판례를 선별해 docs/<영역>/cases.json을 만든다. 판결 본문은 읽지 않고 frontmatter와 `## 참조조문`만 본다.

사용: python3 scripts/batch2/select_cluster.py <precedent-kr/세무/대법원 경로> [영역 ...]
설정: docs/batch2/clusters.json  {영역: {"articles": ["법명(공백 없음) 제N조", ...], "articles_before2000": [...], "seed": 정수}}
  articles_before2000이 있으면 2000년 전 선고 판결(hold-out)은 그 목록으로 고른다(같은 번호가 옛 법에서 다른 조문인 경우).
규칙(모든 영역 공통, 2026-12-21 고정):
- 참조조문에 조문군의 조문이 하나라도 있는 세무 대법원 판결. 사건번호(첫 번호) 중복은 처음 것만.
- 보정용 = 2000~2014년 선고, 40건 넘으면 seed로 40건 무작위. 검증용 = 2015년 이후 선고, 50건 넘으면 seed로 50건.
- hold-out = 2000년 전 선고 중 개봉 이력 없는 것, 30건 넘으면 seed로 30건.
- opened = docs/batch2/opened_before.json(이 묶음 전 영역의 추출 JSON에 file 또는 사건번호가 있던 판결)에 있으면 true.
  검증용의 opened 판결은 결과표에서 '개봉 이력 있음'으로 따로 센다.
"""
import sys, re, json, pathlib, random
root = pathlib.Path(sys.argv[1])
base = pathlib.Path(__file__).resolve().parents[2]
clusters = json.load(open(base / 'docs/batch2/clusters.json', encoding='utf-8'))
opened = set(json.load(open(base / 'docs/batch2/opened_before.json', encoding='utf-8')))
tok = re.compile(r'(?:구\s*)?([가-힣·ㆍ]+(?:\s[가-힣·ㆍ]+)*?(?:\s(?:시행령|시행규칙))?)(?:\([^)]*\))?\s*(?=제\d+조)|제(\d+)조(?:의(\d+))?')
idx = []
for f in sorted(root.glob('*.md')):
    t = f.read_text(encoding='utf-8')
    m = re.search(r"선고일자: '?(\d{4})-?(\d{2})-?(\d{2})", t[:800])
    if not m: continue
    s = re.search(r'## 참조조문\n(.*?)\n## ', t, re.S)
    arts, cur = set(), None
    if s:
        for mm in tok.finditer(s.group(1)):
            if mm.group(1):
                name = re.sub(r'\s+', '', mm.group(1))
                if re.search(r'(법|령|규칙|법률)$', name): cur = name
            elif cur:
                arts.add(f"{cur} 제{mm.group(2)}조" + (f"의{mm.group(3)}" if mm.group(3) else ''))
    cn = re.search(r'사건번호: (.*)', t[:800])
    case = re.split(r'[,\s]', cn.group(1).strip().strip("'"))[0] if cn else f.stem
    idx.append(dict(file=f.name, case=case, date='-'.join(m.groups()), arts=arts))
for name in (sys.argv[2:] or list(clusters)):
    cfg = clusters[name]; want = set(cfg['articles']); old = set(cfg.get('articles_before2000', cfg['articles'])); rnd = random.Random(cfg['seed'])
    sets = {'calibration': [], 'validation': [], 'holdout': []}; seen = set()
    for e in idx:
        if not (e['arts'] & (old if e['date'] < '2000' else want)) or e['case'] in seen: continue
        seen.add(e['case'])
        y = int(e['date'][:4]); op = e['file'] in opened
        k = 'calibration' if 2000 <= y <= 2014 else 'validation' if y >= 2015 else 'holdout'
        if k == 'holdout' and op: continue
        sets[k].append(dict(file=e['file'], case=e['case'], date=e['date'], opened=op))
    pool = {k: len(v) for k, v in sets.items()}
    for k, cap in (('calibration', 40), ('validation', 50), ('holdout', 30)):
        if len(sets[k]) > cap:
            sets[k] = sorted(rnd.sample(sets[k], cap), key=lambda e: e['file'])
    out = base / 'docs' / name; out.mkdir(parents=True, exist_ok=True)
    json.dump(dict(domain=name, articles=cfg['articles'], articles_before2000=sorted(old), seed=cfg['seed'], pool=pool, **sets),
              open(out / 'cases.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(name, 'pool', pool, 'selected', {k: len(v) for k, v in sets.items()},
          'val opened', sum(e['opened'] for e in sets['validation']))
