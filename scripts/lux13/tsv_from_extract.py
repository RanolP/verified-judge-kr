"""사치성 재산 중과 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/lux13/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 luxury가 아니거나 holding이 heavy/not_heavy/undetermined가 아니면 건너뛴다.
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date, 없으면 선고일. 면적은 ㎡ 소수점을 버리지 않도록 ×100 자연수(areaX100).
"""
import json, sys, re
CAT = {'villa': '.villa', 'golf': '.golf', 'luxury_house': '.luxuryHouse', 'entertainment': '.entertainment', 'ship': '.ship'}
HT = {'detached': '.detached', 'apartment': '.apartment'}
TAX = {'acquisition': '.acquisition', 'property': '.property'}
B = [('amenity', 'amenity'), ('residential', 'residential_use'), ('memberGolf', 'registered_member_golf'),
     ('entertainmentActual', 'entertainment_actual'), ('changeOfUse', 'change_of_use_exception'), ('attachedLand', 'part_of_land')]
EXP = {'heavy': 'heavy', 'not_heavy': 'notHeavy', 'undetermined': 'undetermined'}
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
            if it.get('kind') != 'luxury': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B) and it.get('building_area') is None: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('tax') in TAX: f.append(f"tax := some {TAX[it['tax']]}")
            if it.get('category') in CAT: f.append(f"category := some {CAT[it['category']]}")
            if it.get('house_type') in HT: f.append(f"houseType := some {HT[it['house_type']]}")
            for k, s in [('buildingArea', 'building_area'), ('landArea', 'land_area')]:
                if isinstance(it.get(s), (int, float)): f.append(f'{k} := some {int(round(it[s] * 100))}')
            if isinstance(it.get('value'), (int, float)): f.append(f"value := some {int(round(it['value']))}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
