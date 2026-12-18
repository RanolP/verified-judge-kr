"""음주운전·음주측정거부 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/dui44/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 drunk_driving/refusal이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다(lawful = 죄 성립·처분 적법).
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 혈중알코올농도(%)는 1/1000% 단위 정수(bacMilli)로 바꾼다(0.052 → 52).
- 기준일: event_date(운전일), 없으면 선고일.
"""
import json, sys, re
KD = {'drunk_driving': '.drunk', 'refusal': '.refusal'}
B = [('driving', 'driving'), ('onRoad', 'on_road'), ('bacProven', 'bac_proven'), ('suspicion', 'suspicion'), ('refused', 'refused'), ('lawfulRequest', 'lawful_request')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            why = None
            if it.get('kind') not in KD: why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and it.get('bac') is None and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}', f"kind := {KD[it['kind']]}"]
            b = it.get('bac')
            if isinstance(b, str):
                try: b = float(b.strip('%'))
                except ValueError: b = None
            if isinstance(b, (int, float)) and 0 <= b < 1: f.append(f'bacMilli := some {round(b * 1000)}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
