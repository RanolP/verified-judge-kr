import re, pathlib, json, sys
root = pathlib.Path(sys.argv[1])
out=[]
for f in sorted(root.glob('*.md')):
    t=f.read_text(encoding='utf-8')
    m=re.search(r"선고일자: '?(\d{4}-\d\d-\d\d)", t[:800])
    if not m: continue
    s=re.search(r'## 참조조문\n(.*?)\n## ', t, re.S)
    if not s: continue
    ref=s.group(1)
    # find 법인세법 제52조 or 법인세법 시행령 제88조 mentions with law-context
    hit52=hit88=False
    cur=None
    for mm in re.finditer(r'((?:구\s*)?법인세법(?:\s*시행령)?|[가-힣]+(?:\s[가-힣]+)*?(?:법|령|규칙))(?:\([^)]*\))?|제(\d+)조(?:의\d+)?', ref):
        if mm.group(1):
            cur=mm.group(1)
        elif cur:
            n=mm.group(2)
            if '법인세법' in cur and '시행령' not in cur and n=='52' and not mm.group(0).count('의'): hit52=True
            if '법인세법' in cur and '시행령' in cur and n=='88' and not mm.group(0).count('의'): hit88=True
    if hit52 or hit88:
        fm=t[:t.find('\n---',4)]
        get=lambda k: (re.search(k+r': (.*)',fm) or [None,''])[1].strip().strip("'")
        out.append(dict(file=f.name, date=m.group(1), case=get('사건번호'), name=get('사건명'), h52=hit52,h88=hit88))
yrs=[o for o in out if o['date'][:4]>='2000']
print(len(out), len(yrs), sum(o['date'][:4]<='2014' for o in yrs), sum(o['date'][:4]>='2015' for o in yrs))
json.dump(yrs, open(sys.argv[2],'w'), ensure_ascii=False, indent=1)
