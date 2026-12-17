"""소득 구분 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/pit20/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 classification이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- assessed_as가 없으면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date, 없으면 선고일. correct_as(대법원이 본 구분)는 입력이 아니라 note로만 남긴다.
"""
import json, sys, re
KIND = {'business': '.business', 'employment': '.employment', 'other_income': '.otherIncome', 'interest': '.interest',
        'dividend': '.dividend', 'capital_gain': '.capitalGain', 'retirement': '.retirement', 'not_income': '.notIncome'}
B = [('employmentRel', 'employment_relation'), ('continuous', 'continuous'), ('listedOther', 'listed_other'),
     ('statutory', 'statutory_exclusion')]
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
            if it.get('kind') != 'classification': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('assessed_as') not in KIND: why = 'assessed 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}', f"assessed := {KIND[it['assessed_as']]}"]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (f"[법원 구분 {it.get('correct_as')}] " + (it.get('holding_note') or '')).replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
