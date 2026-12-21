"""1세대1주택 새 hold-out 목록(본문을 읽지 않고 기계적으로 고른다).

사용: python3 -X utf8 scripts/pit_onehouse/select_holdout2.py <precedent-kr/세무 경로>

기준:
  1. 이전 세션이 연 판결(calibration/validation/holdout_extract.json, holdout.json)은 뺀다.
  2. (가) cases.json(참조조문 기준 선별)의 대법원 2015년 이후 선고 중 미열람 판결.
     (나) 참조조문 기준에는 안 걸리지만 본문에 "1세대 1주택"이 3회 이상 나오는
          1990년 이후 선고 판결 중 대법원 1990년대·2015년 이후, 하급심 전부.
  대법원 2000~2014년 선고는 보정용 연도이므로 hold-out에 넣지 않는다.
"""
import json, re, pathlib, sys
root = pathlib.Path(sys.argv[1])
D = pathlib.Path('docs/pit_onehouse')
cases = json.load(open(D / 'cases.json', encoding='utf-8'))
opened = set(json.load(open(D / 'holdout.json', encoding='utf-8'))['files'])
for n in ['calibration_extract', 'validation_extract', 'holdout_extract']:
    for x in json.load(open(D / f'{n}.json', encoding='utf-8')):
        opened.add(('대법원/' if x['file'].startswith('대법원_') else '하급심/') + x['file'])
files = {}
for x in cases:
    if x['cls'] == 'validation' and x['file'] not in opened:
        files[x['file']] = 'sc2015_cited'
selected = {x['file'] for x in cases}
for court in ['대법원', '하급심']:
    for f in sorted((root / court).glob('*.md')):
        k = f'{court}/{f.name}'
        if k in opened or k in selected:
            continue
        t = f.read_text(encoding='utf-8')
        m = re.search(r"선고일자: '?(\d{4})", t[:800])
        if not m or len(re.findall(r'1\s*세대\s*1\s*주택', t)) < 3:
            continue
        y = int(m.group(1))
        if y < 1990 or (court == '대법원' and 2000 <= y <= 2014):
            continue
        files[k] = ('sc' if court == '대법원' else 'lower') + ('1990s' if y < 2000 else '2000_14' if y < 2015 else '2015')
from collections import Counter
print(len(files), Counter(files.values()))
json.dump({'note': '1세대1주택 새 hold-out. 목록을 고정한 뒤 규칙(PIT/OneHouse/Statute.lean) 동결 전에는 본문을 열지 않는다.',
           'files': files}, open(D / 'holdout2.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
