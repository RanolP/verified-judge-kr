"""교통사고처리 특례 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/traffic3/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 exception이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다(lawful = 공소 제기 가능).
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(사고일), 없으면 선고일.
"""
import json, sys, re
IT = {k: '.' + v for k, v in {'signal': 'signal', 'centerline': 'centerline', 'speeding': 'speeding', 'overtaking': 'overtaking',
      'railroad': 'railroad', 'crosswalk': 'crosswalk', 'unlicensed': 'unlicensed', 'drunk': 'drunk', 'sidewalk': 'sidewalk',
      'passenger': 'passenger', 'school_zone': 'schoolZone', 'cargo': 'cargo', 'other': 'other'}.items()}
B = [('injuryOnly', 'injury_only'), ('fled', 'fled'), ('exceptionMet', 'exception_met'), ('insured', 'insured'),
     ('seriousInjury', 'serious_injury'), ('consent', 'victim_consent')]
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
            if it.get('kind') != 'exception': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and it.get('exception_item') is None and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('exception_item') in IT: f.append(f"item := some {IT[it['exception_item']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
