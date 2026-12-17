import sys, re, pathlib, collections
root = pathlib.Path(sys.argv[1]); since = int(sys.argv[2])
law_re = re.compile(r'(?:구\s*)?([가-힣·ㆍ]+(?:\s[가-힣·ㆍ]+)*?(?:법률|법|시행령|시행규칙|규칙|령))(?:\([^)]*\))?\s*(?=제\d)')
tok = re.compile(r'(?:구\s*)?([가-힣·ㆍ]+(?:\s(?:시행령|시행규칙))?)(?:\([^)]*\))?\s*(?=제\d+조)|제(\d+)조(?:의(\d+))?')
laws = collections.Counter(); arts = collections.Counter(); ncase = 0
for f in root.glob('*.md'):
    m = re.search(r'선고일자: (\d{4})', f.read_text(encoding='utf-8')[:600])
    if not m or int(m.group(1)) < since: continue
    t = f.read_text(encoding='utf-8')
    s = re.search(r'## 참조조문\n(.*?)\n## ', t, re.S)
    if not s: continue
    ncase += 1
    cur = None; seen_l = set(); seen_a = set()
    for mm in tok.finditer(s.group(1)):
        if mm.group(1):
            name = mm.group(1).strip()
            if re.search(r'(법|령|규칙)$', name): cur = name
        elif cur:
            a = f"{cur} 제{mm.group(2)}조" + (f"의{mm.group(3)}" if mm.group(3) else "")
            seen_a.add(a); seen_l.add(cur)
    laws.update(seen_l); arts.update(seen_a)
print("cases", ncase)
print("== laws"); [print(c, l) for l, c in laws.most_common(25)]
print("== articles"); [print(c, a) for a, c in arts.most_common(40)]
