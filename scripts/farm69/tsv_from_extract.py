"""자경농지 감면·비과세 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/farm69/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 farm이 아니거나 holding이 qualifies/not_qualifies/undetermined가 아니면 건너뛴다.
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(양도일), 없으면 선고일. 자경 기간은 ×10(0.1년 단위) 자연수.
"""
import json, sys, re
REG = {'reduction': '.reduction', 'exemption': '.exemption', 'replacement': '.replacement'}
B = [('resident', 'resident'), ('selfCultivation', 'self_cultivation'), ('farmland', 'farmland_at_transfer'), ('urban', 'urban_excluded')]
EXP = {'qualifies': 'qualifies', 'not_qualifies': 'notQualifies', 'undetermined': 'undetermined'}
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
            if it.get('kind') != 'farm': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B) and it.get('years_farmed') is None: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('regime') in REG: f.append(f"regime := some {REG[it['regime']]}")
            if isinstance(it.get('years_farmed'), (int, float)): f.append(f"yearsX10 := some {int(round(it['years_farmed'] * 10))}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
