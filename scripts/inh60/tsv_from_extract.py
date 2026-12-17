"""재산평가 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/inh60/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 valuation이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- method_used가 없으면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(평가기준일), 없으면 선고일.
"""
import json, sys, re
ASSET = {'land': '.land', 'building': '.building', 'listed_stock': '.listedStock', 'unlisted_stock': '.unlistedStock', 'other': '.other'}
METHOD = {'sale': '.sale', 'appraisal': '.appraisal', 'auction': '.auction', 'supplementary': '.supplementary', 'other': '.other'}
B = [('inPeriod', 'evidence_in_period'), ('armsLength', 'arms_length'), ('comparable', 'comparable'),
     ('marketExists', 'market_value_exists'), ('supplementaryOk', 'supplementary_ok')]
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
            if it.get('kind') != 'valuation': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('method_used') not in METHOD: why = 'method 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}', f"method := {METHOD[it['method_used']]}"]
            if it.get('asset') in ASSET: f.append(f"asset := some {ASSET[it['asset']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
