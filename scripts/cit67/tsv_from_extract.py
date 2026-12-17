"""소득처분 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/cit67/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 disposition이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- disposition(과세관청 처분)이 없으면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(사업연도 말), 없으면 선고일.
"""
import json, sys, re
DISP = {'dividend': '.dividend', 'bonus': '.bonus', 'other_outflow': '.otherOutflow', 'other_income': '.otherIncome', 'retained': '.retained'}
REC = {'shareholder': '.shareholder', 'officer': '.officer', 'employee': '.employee', 'corporation_or_business': '.business',
       'other_person': '.otherPerson', 'unclear': '.unclear', 'representative': '.representative'}
B = [('outflow', 'outflow'), ('estimated', 'estimated'), ('realRep', 'real_representative'),
     ('alreadyTaxed', 'already_taxed_recipient'), ('recovered', 'recovered')]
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
            if it.get('kind') != 'disposition': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('disposition') not in DISP: why = 'disposition 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}', f"disposition := {DISP[it['disposition']]}"]
            if it.get('recipient') in REC: f.append(f"recipient := some {REC[it['recipient']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
