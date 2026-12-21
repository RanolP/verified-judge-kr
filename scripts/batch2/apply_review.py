"""판결문 대조 결과(review.json)를 추출 JSON에 덮어쓴다. 원 추출 파일은 그대로 두고 표준출력으로 낸다.

사용: python3 scripts/batch2/apply_review.py <extract.json> <review.json> <precedent-kr/세무/대법원 경로> > reviewed.json
review.json: [{"file": 판결 파일명, "issue_id": "1", "field": 필드명, "old": 원값, "new": 새값, "quote": 판결문 인용, "reason": 이유}]
- field가 "__drop__"이면 그 쟁점의 kind를 "other"로 바꾼다(쟁점 아님 판정).
- quote(공백 무시)가 그 판결 파일에 실제로 없으면 그 정정은 적용하지 않고 stderr에 적는다(대조 근거 없는 정정 차단).
- old가 현재 값과 다르면 적용하지 않는다.
- 판결 단위 `law_version` 아래 필드의 정정도 같은 조건으로 적용한다(2026-12-21 추가. 그 전에 끝난 영역도 이 규칙으로 다시 채점했다).
"""
import sys, json, re, pathlib
ext = json.load(open(sys.argv[1], encoding='utf-8')); rev = json.load(open(sys.argv[2], encoding='utf-8')); root = pathlib.Path(sys.argv[3])
norm = lambda s: re.sub(r'\s+', '', s or '')
files = {c['file'] for c in ext}
ok = bad = 0
for r in rev:
    if r['file'] not in files: continue
    text = norm((root / r['file']).read_text(encoding='utf-8'))
    c = next(c for c in ext if c['file'] == r['file'])
    it = next((i for i in c['issues'] if str(i['id']) == str(r['issue_id'])), None)
    q = norm(r.get('quote'))
    # 판결 단위 필드(law_version 아래)의 정정: field가 'law_version.x'이거나, 쟁점에 없고 law_version에 있는 이름이면 거기에 적용한다.
    fld = r['field'].split('.', 1)[1] if r['field'].startswith('law_version.') else r['field']
    lv = c.get('law_version') if isinstance(c.get('law_version'), dict) else None
    if lv is not None and fld in lv and (r['field'].startswith('law_version.') or it is None or fld not in it):
        if len(q) < 8 or q not in text:
            print('#REJECT 인용 불일치', r['file'], r['issue_id'], r['field'], file=sys.stderr); bad += 1; continue
        if lv.get(fld) != r['old']:
            print('#REJECT old 불일치', r['file'], r['issue_id'], r['field'], lv.get(fld), r['old'], file=sys.stderr); bad += 1; continue
        lv[fld] = r['new']; ok += 1; continue
    if it is None or len(q) < 8 or q not in text:
        print('#REJECT 인용 불일치', r['file'], r['issue_id'], r['field'], file=sys.stderr); bad += 1; continue
    if r['field'] == '__drop__':
        it['kind'] = 'other'; ok += 1; continue
    if it.get(r['field']) != r['old']:
        print('#REJECT old 불일치', r['file'], r['issue_id'], r['field'], it.get(r['field']), r['old'], file=sys.stderr); bad += 1; continue
    it[r['field']] = r['new']; ok += 1
print(f'#APPLIED {ok} REJECTED {bad}', file=sys.stderr)
json.dump(ext, sys.stdout, ensure_ascii=False, indent=1)
