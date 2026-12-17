"""대도시 내 법인 부동산 취득 중과 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/metro13/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 metro_heavy가 아니거나 holding이 heavy/not_heavy/undetermined가 아니면 건너뛴다.
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date, 없으면 선고일.
"""
import json, sys, re
TRIG = {'establishment': '.establishment', 'branch': '.branch', 'relocation': '.relocation', 'head_office_build': '.headOfficeBuild', 'other': '.other'}
TAX = {'registration': '.registration', 'acquisition': '.acquisition'}
B = [('inMetro', 'in_metro'), ('recognized', 'trigger_recognized'), ('dormant', 'dormant_company'), ('within5y', 'within_5y'),
     ('related', 'related_to_trigger'), ('excludedIndustry', 'excluded_industry'), ('directUse', 'direct_use'),
     ('justifiable', 'justifiable_reason'), ('merger', 'merger_exception')]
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
            if it.get('kind') != 'metro_heavy': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('tax') in TAX: f.append(f"tax := some {TAX[it['tax']]}")
            if it.get('trigger') in TRIG: f.append(f"trigger := some {TRIG[it['trigger']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
