"""양도·취득의 시기 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/pit98/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 timing이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- txn과 날짜·사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(과세대상 양도일), 없으면 선고일.
"""
import json, sys, re
TX = {'sale': '.sale', 'auction': '.auction', 'expropriation': '.expropriation', 'exchange': '.exchange',
      'contribution_corp': '.corpContribution', 'contribution_partnership': '.partnershipContribution',
      'inheritance': '.inheritance', 'gift': '.gift', 'self_built': '.selfBuilt', 'member_housing': '.memberHousing',
      'property_division': '.propertyDivision', 'no_consideration': '.noConsideration',
      'adverse_possession': '.adversePossession', 'replotting': '.replotting', 'other': '.other'}
BS = {'payment': '.payment', 'registration': '.registration', 'reg_cause': '.regCause', 'balance_due': '.balanceDue',
      'first_part': '.firstPart', 'contract': '.contract', 'delivery': '.delivery', 'completion': '.completion', 'use': '.use',
      'succession': '.succession', 'prior_acq': '.priorAcq', 'effect': '.effect', 'expropriation_start': '.expropriationStart',
      'suit_final': '.suitFinal', 'other': '.other'}
SD = {'before': '.before', 'on_or_after': '.onOrAfter'}
D = [('contract', 'contract_date'), ('firstPart', 'first_part_date'), ('paid', 'paid_date'), ('balanceDue', 'balance_due_date'),
     ('regCause', 'reg_cause_date'), ('reg', 'reg_date'), ('delivery', 'delivery_date'), ('lastDue', 'last_due_date'),
     ('completion', 'completion_date'), ('use', 'use_date'), ('succession', 'succession_date'), ('priorAcq', 'prior_acq_date'),
     ('effect', 'effect_date'), ('expStart', 'expropriation_start_date'), ('suitFinal', 'suit_final_date'),
     ('taxDate', 'tax_date'), ('cutoff', 'cutoff_date')]
B = [('payUnclear', 'payment_unclear'), ('regBeforePay', 'reg_before_payment'), ('dueFixed', 'last_due_fixed'),
     ('unfinished', 'unfinished_asset'), ('noPermit', 'no_permit'), ('ownershipDispute', 'ownership_dispute_deposit')]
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
            n = it.get('n_installments')
            n = n if isinstance(n, int) and not isinstance(n, bool) and n >= 0 else None
            why = None
            if it.get('kind') != 'timing': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif (it.get('txn') not in TX and all(ymd(it.get(s)) is None for _, s in D) and n is None
                  and all(not isinstance(it.get(s), bool) for _, s in B) and it.get('tax_basis') not in BS): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f"date := {ymd(it.get('event_date')) or c['date'].replace('-', '')}"]
            if it.get('mode') == 'acquisition': f.append('acquisition := some true')
            if it.get('txn') in TX: f.append(f"txn := some {TX[it['txn']]}")
            f += [f'{k} := some {ymd(it[s])}' for k, s in D if ymd(it.get(s))]
            if n is not None: f.append(f'nInst := some {n}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            if it.get('tax_basis') in BS: f.append(f"taxBasis := some {BS[it['tax_basis']]}")
            if it.get('tax_side') in SD and ymd(it.get('cutoff_date')): f.append(f"taxSide := some {SD[it['tax_side']]}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
