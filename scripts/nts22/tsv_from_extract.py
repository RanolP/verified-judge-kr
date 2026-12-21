"""납세의무의 성립·확정과 경정의 효력 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/nts22/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 other이거나 dispute가 표에 없거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일(date): event_date(다투는 처분일), 없으면 선고일.
"""
import json, sys, re
DISPUTE = {'law_applies': 'lawApplies', 'insolvency': 'insolvency', 'needs_accrual': 'needsAccrual', 'needs_fixing': 'needsFixing',
           'transferee': 'transferee', 'notice_nature': 'noticeNature', 'contest_in_collection': 'contestInCollection',
           'income_notice': 'incomeNotice', 'corr_target': 'corrTarget', 'corr_grounds': 'corrGrounds', 'corr_amount': 'corrAmount'}
TAX = {'income': 'income', 'capital_gains': 'capitalGains', 'corp': 'corp', 'vat': 'vat', 'other_self': 'otherSelf',
       'gov_assessed': 'govAssessed', 'withholding': 'withholding', 'stamp': 'stamp', 'penalty': 'penalty', 'surcharge': 'surcharge'}
REL = {'increase': 'increase', 'decrease': 'decrease', 'separate': 'separate'}
TGT = {'original': 'original', 'corrected': 'corrected'}
DATES = [('periodEnd', 'period_end'), ('eventDate', 'accrual_event_date'), ('payDate', 'payment_date'), ('noticeDate', 'notice_received_date'),
         ('returnDate', 'return_date'), ('assessDate', 'assessment_date'), ('ref', 'ref_date'), ('legalDue', 'legal_due_date')]
BOOLS = [('paid', 'paid'), ('deemedNotice', 'deemed_by_notice'), ('noticeValid', 'notice_valid'), ('returned', 'returned'),
         ('claimFiled', 'claim_filed'), ('sameAsReturn', 'notice_same_as_return'), ('priorVoid', 'prior_void'), ('toCorp', 'notice_to_corp'),
         ('plaintiffIsCorp', 'plaintiff_is_corp'), ('netIncrease', 'net_increase'), ('objectionExpired', 'objection_expired'),
         ('claimExpired', 'claim_period_expired')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}

def ymd(s):
    m = re.fullmatch(r'(\d{4})-(\d{2})-(\d{2})', s.strip()) if isinstance(s, str) else None
    return m.group(1) + m.group(2) + m.group(3) if m else None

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
            if it.get('kind') not in ('accrual_fixing', 'correction'): why = 'kind other'
            elif it.get('dispute') not in DISPUTE: why = 'dispute ' + str(it.get('dispute'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = ymd(it.get('event_date')) or c['date'].replace('-', '')
            f = [f'date := {date}', f"dispute := some .{DISPUTE[it['dispute']]}"]
            if it.get('tax') in TAX: f.append(f"tax := some .{TAX[it['tax']]}")
            for k, s in DATES:
                d = ymd(it.get(s))
                if d: f.append(f'{k} := some {d}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in BOOLS if isinstance(it.get(s), bool)]
            if it.get('relation') in REL: f.append(f"corr := some .{REL[it['relation']]}")
            if it.get('suit_target') in TGT: f.append(f"target := some .{TGT[it['suit_target']]}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
