import re, pathlib, json, sys, collections
root = pathlib.Path(sys.argv[1])
seen = {c['file'] for c in json.load(open('cases.json'))}
old20=[]; only8789=[]
for f in sorted(root.glob('*.md')):
    if f.name in seen: continue
    t=f.read_text(encoding='utf-8')
    m=re.search(r"선고일자: '?(\d{4}-\d\d-\d\d)", t[:800])
    s=re.search(r'## 참조조문\n(.*?)\n## ', t, re.S)
    if not m or not s: continue
    ref=s.group(1); y=int(m.group(1)[:4])
    hits=set(); cur=None
    for mm in re.finditer(r'((?:구\s*)?법인세법(?:\s*시행령)?|[가-힣]+(?:\s[가-힣]+)*?(?:법|령|규칙))(?:\([^)]*\))?|제(\d+)조(?!의)', ref):
        if mm.group(1): cur=mm.group(1)
        elif cur and '법인세법' in cur:
            hits.add(('령' if '시행령' in cur else '법')+mm.group(2))
    rec=dict(file=f.name,date=m.group(1))
    if 1990<=y<=1999 and ('법20' in hits or '령46' in hits): old20.append(rec)
    if y>=2000 and ('령87' in hits or '령89' in hits): only8789.append(rec)
print('old20 1990s', len(old20), collections.Counter(r['date'][:4] for r in old20))
print('87/89 only 2000+', len(only8789), collections.Counter(r['date'][:3] for r in only8789))
json.dump(dict(old20=old20, only8789=only8789), open('holdout_pool.json','w'), ensure_ascii=False, indent=1)
