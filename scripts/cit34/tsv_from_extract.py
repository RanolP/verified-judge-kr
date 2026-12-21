"""대손금·대손충당금 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/cit34/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 baddebt가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- disposition이 없으면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(다투는 사업연도 종료일), 없으면 선고일.
"""
import json, sys, re
DISP = {'deny_loss': '.denyLoss', 'include_income': '.includeIncome', 'deny_reserve': '.denyReserve', 'waiver': '.waiver'}
GR = {'extinct': '.extinct', 'insolvency': '.insolvency', 'dishonor': '.dishonor', 'small': '.small'}
CL = {'trade': '.trade', 'loan': '.loan', 'note_or_due': '.noteOrDue', 'tort_damages': '.tortDamages', 'other': '.other'}
B = [('exists_', 'claim_exists'), ('uncollectible', 'uncollectible_in_year'), ('booked', 'booked_in_year'), ('sixMonths', 'six_months_passed'),
     ('mortgage', 'mortgage_on_debtor'), ('guarantee', 'guarantee_claim'), ('guaranteeExempt', 'guarantee_exempt'),
     ('relatedAtLoan', 'related_at_loan'), ('relatedAtLoss', 'related_at_loss'), ('unrelatedBiz', 'advance_unrelated'),
     ('gaapTarget', 'gaap_target'), ('financial', 'financial_institution'), ('officeNarrowed', 'office_limit_narrowed'),
     ('waived', 'waiver_expressed'), ('reserveOnly', 'reserve_only')]
D = [('dishonorDate', 'dishonor_date'), ('guaranteeDate', 'guarantee_date'), ('dueDate', 'due_date'), ('loanDate', 'loan_date')]
R = [('balance', 'balance'), ('lossAmount', 'loss_amount'), ('prevBalance', 'prev_balance'), ('regulator', 'regulator_required'),
     ('reserveBooked', 'booked'), ('allowed', 'allowed_by_office')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}

def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None

def nat(v):
    return v if isinstance(v, int) and not isinstance(v, bool) and v >= 0 else None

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
            if it.get('kind') != 'baddebt': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('disposition') not in DISP: why = 'disposition 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = ymd(it.get('event_date')) or c['date'].replace('-', '')
            f = [f'date := {date}', f"disp := some {DISP[it['disposition']]}"]
            if it.get('loss_ground') in GR: f.append(f"ground := some {GR[it['loss_ground']]}")
            if it.get('claim_type') in CL: f.append(f"claim := some {CL[it['claim_type']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {ymd(it.get(s))}' for k, s in D if ymd(it.get(s))]
            if nat(it.get('claim_amount')) is not None: f.append(f"amount := some {it['claim_amount']}")
            rv = it.get('reserve') or {}
            f += [f'{k} := some {rv[s]}' for k, s in R if nat(rv.get(s)) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
