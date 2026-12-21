"""1세대1주택 판례 선별.

사용: python3 -X utf8 scripts/pit_onehouse/select_cases.py <precedent-kr/세무 경로> <출력 json>

기준(본문을 읽지 않고 기계적으로 적용):
  1. `## 참조조문`에 소득세법 제89조·제94조 또는 소득세법 시행령 제154조·제155조·제156조가 있다
     ("현행 제89조 참조" 같은 괄호 안 표기도 포함한다).
  2. 판시사항·판결요지·판례내용 어딘가에 "1세대 1주택"(띄어쓰기 무관)이 있다.
     (제94조·제89조는 과세대상 자산, 농지 교환 등 다른 쟁점에도 인용되므로 거른다.)
분류: 대법원 2000~2014 선고 = calibration, 대법원 2015~ = validation,
      대법원 ~1999 = old, 하급심 = lower.
"""
import re, pathlib, json, sys
root = pathlib.Path(sys.argv[1])
ARTS = {('법', '89'), ('법', '94'), ('령', '154'), ('령', '155'), ('령', '156')}
out = []
for court in ['대법원', '하급심']:
    for f in sorted((root / court).glob('*.md')):
        t = f.read_text(encoding='utf-8')
        m = re.search(r"선고일자: '?(\d{4}-\d\d-\d\d)", t[:800])
        s = re.search(r'## 참조조문\n(.*?)\n## ', t, re.S)
        if not m or not s:
            continue
        ref = s.group(1)
        cur = None
        hits = set()
        for mm in re.finditer(r'((?:구\s*)?소득세법(?:\s*시행령|\s*시행규칙)?|[가-힣]+(?:\s[가-힣]+)*?(?:법|령|규칙))(?=[\s(,]|$)|제(\d+)조(의\d+)?', ref):
            if mm.group(1):
                cur = mm.group(1).replace(' ', '')
            elif cur and '소득세법' in cur and not mm.group(3) and '시행규칙' not in cur:
                hits.add(('령' if '시행령' in cur else '법', mm.group(2)))
        hits &= ARTS
        if not hits or not re.search(r'1\s*세대\s*1\s*주택', t):
            continue
        fm = t[:t.find('\n---', 4)]
        get = lambda k: (re.search(k + r': (.*)', fm) or [None, ''])[1].strip().strip("'")
        y = int(m.group(1)[:4])
        cls = 'lower' if court == '하급심' else 'old' if y < 2000 else 'calibration' if y <= 2014 else 'validation'
        out.append(dict(file=f'{court}/{f.name}', date=m.group(1), case=get('사건번호'), name=get('사건명'),
                        court=get('법원명'), cls=cls, arts=sorted(a + b for a, b in hits)))
from collections import Counter
print(len(out), Counter(o['cls'] for o in out))
json.dump(out, open(sys.argv[2], 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
