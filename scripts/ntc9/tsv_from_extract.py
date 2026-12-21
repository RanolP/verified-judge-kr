"""납세고지의 방식과 하자 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/ntc9/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 notice가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- 사실 필드(날짜·posture 제외)가 전부 null이고 posture도 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(고지일), 없으면 선고일. accrual_date·due_date는 있으면 그대로 옮긴다.
"""
import json, sys, re
B = [('issued', 'document_issued'), ('year', 'year_stated'), ('item', 'item_stated'), ('amount', 'amount_stated'), ('basis', 'basis_stated'),
     ('base', 'base_stated'), ('rate', 'rate_stated'), ('dueStated', 'due_stated'), ('place', 'place_stated'), ('special', 'special_items_met'),
     ('separate', 'separately_stated'), ('identifiable', 'taxpayer_identifiable'), ('priorGiven', 'prior_doc_given'),
     ('priorComplete', 'prior_doc_complete'), ('recovery', 'recovery'), ('recoveryClear', 'recovery_clear'), ('latePenaltyOnly', 'late_penalty_only')]
PP = {'in_notice': '.inNotice', 'attached': '.attached', 'separate': '.separate', 'none': '.missing'}
PO = {'revocation': '.revocation', 'nullity': '.nullity', 'prior_disposition': '.prior'}
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            why = None
            if it.get('kind') != 'notice': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif (all(not isinstance(it.get(s), bool) for _, s in B) and it.get('per_person_amount') not in PP
                  and it.get('posture') not in PO and ymd(it.get('due_date')) is None): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f"date := {ymd(it.get('event_date')) or c['date'].replace('-', '')}"]
            if ymd(it.get('accrual_date')): f.append(f"accrual := some {ymd(it['accrual_date'])}")
            if ymd(it.get('due_date')): f.append(f"dueDate := some {ymd(it['due_date'])}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            if it.get('per_person_amount') in PP: f.append(f"perPerson := some {PP[it['per_person_amount']]}")
            if it.get('posture') in PO: f.append(f"posture := some {PO[it['posture']]}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
