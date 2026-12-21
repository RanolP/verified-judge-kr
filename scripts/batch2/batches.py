"""B 단계 추출 묶음 만들기/합치기. 사용: batches.py make <영역> <작업 디렉터리> | merge <영역> <작업 디렉터리>
make: validation·holdout 판결을 20건 안팎 묶음으로 나눠 <작업>/<영역>_<n>.json({set, files, out})을 쓴다.
merge: 묶음 출력(<작업>/<영역>_<n>.out.json)을 docs/<영역>/val_extract.json, ho_extract.json으로 합친다(cases.json 순서, 빠진 판결은 오류)."""
import sys, json, pathlib
cmd, dom, work = sys.argv[1:4]; W = pathlib.Path(work); W.mkdir(parents=True, exist_ok=True)
cases = json.load(open(f'docs/{dom}/cases.json', encoding='utf-8'))
items = [('val', e['file']) for e in cases['validation']] + [('ho', e['file']) for e in cases['holdout']]
n = max(1, -(-len(items) // 20)); size = -(-len(items) // n)
chunks = [items[i:i + size] for i in range(0, len(items), size)]
if cmd == 'make':
    for i, ch in enumerate(chunks):
        json.dump(dict(files=[f for _, f in ch], out=str(W / f'{dom}_{i}.out.json')), open(W / f'{dom}_{i}.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(dom, len(items), 'judgments', len(chunks), 'batches')
else:
    got = {}
    for i in range(len(chunks)):
        for c in json.load(open(W / f'{dom}_{i}.out.json', encoding='utf-8')): got[c['file']] = c
    miss = [f for _, f in items if f not in got]
    if miss: sys.exit(f'빠진 판결: {miss}')
    for s in ('val', 'ho'):
        L = [got[f] for t, f in items if t == s]
        if L: json.dump(L, open(f'docs/{dom}/{s}_extract.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(dom, 'merged')
