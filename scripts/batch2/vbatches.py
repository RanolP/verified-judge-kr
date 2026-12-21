"""C 단계 대조 묶음 만들기/합치기. 사용: vbatches.py make <영역> <작업 디렉터리> | merge <영역> <작업 디렉터리>
make: cal·val·ho 추출의 모든 판결을 22건 안팎 묶음으로 나눈다(<작업>/<영역>_<n>.json: [{extract, file}], 출력은 <영역>_<n>.review.json).
merge: 묶음 출력을 docs/<영역>/review.json으로 합친다."""
import sys, json, pathlib
cmd, dom, work = sys.argv[1:4]; W = pathlib.Path(work); W.mkdir(parents=True, exist_ok=True)
items = []
for s in ('cal', 'val', 'ho'):
    p = pathlib.Path(f'docs/{dom}/{s}_extract.json')
    if p.exists(): items += [dict(extract=str(p.resolve()), file=c['file']) for c in json.load(open(p, encoding='utf-8'))]
n = max(1, -(-len(items) // 22)); size = -(-len(items) // n)
chunks = [items[i:i + size] for i in range(0, len(items), size)]
if cmd == 'make':
    for i, ch in enumerate(chunks):
        json.dump(dict(items=ch, out=str(W / f'{dom}_{i}.review.json')), open(W / f'{dom}_{i}.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(dom, len(items), 'judgments', len(chunks), 'batches')
else:
    out = []
    for i in range(len(chunks)): out += json.load(open(W / f'{dom}_{i}.review.json', encoding='utf-8'))
    json.dump(out, open(f'docs/{dom}/review.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(dom, 'review', len(out), 'corrections')
