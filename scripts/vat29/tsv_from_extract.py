"""부가가치세 과세표준(공급가액) 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/vat29/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 other이거나 목록에 없으면, holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: 공급시기(event_date). 판결이 부가가치세법·시행령을 '(… 개정되기 전의 것)'이라고 적었으면(before_date) 그 개정일 전날을 넘지 않게 한다.
  둘 다 없으면 선고일.
"""
import json, sys, re, datetime
KIND = {'consideration': '.consideration', 'nonmonetary': '.nonMonetary', 'low_price': '.lowPrice', 'reduction': '.reduction',
        'subsidy': '.subsidy', 'land_building': '.landBuilding'}
NATURE = {'price': '.price', 'late_interest': '.lateInterest', 'damages': '.damages', 'cost_pass': '.costPass', 'tip': '.tip',
          'import_base': '.importBase'}
METHOD = {'comparable': '.comparable', 'received_value': '.receivedValue', 'appraisal': '.appraisal', 'formula': '.formula',
          'cost': '.cost', 'other': '.other'}
RED = {'price_cut': '.priceCut', 'early_payment': '.earlyPayment', 'incentive': '.incentive', 'bad_debt': '.badDebt',
       'returned': '.returned', 'lost_before_arrival': '.lostBeforeArrival'}
ENUM = [('nature', 'amount_nature', NATURE), ('method', 'valuation_method', METHOD), ('reduction', 'reduction_type', RED)]
B = [('received', 'received'), ('overlapClaimed', 'overlap_claimed'), ('overlapFound', 'overlap_found'), ('inExchange', 'in_exchange'),
     ('customerBurden', 'customer_burden'), ('separatelyCollected', 'separately_collected'), ('atCost', 'at_cost'),
     ('tipStated', 'tip_separately_stated'), ('tipPaid', 'tip_paid_to_employee'), ('tipBooked', 'tip_booked_as_revenue'),
     ('tipIsWage', 'tip_is_wage'), ('customsCollected', 'customs_collected'), ('goods', 'supply_is_goods'), ('related', 'related_party'),
     ('gratuitous', 'gratuitous'), ('undulyLow', 'unduly_low'), ('realEstateLease', 'real_estate_lease'),
     ('comparableExists', 'comparable_exists'), ('valuationSound', 'valuation_sound'), ('reclamation', 'reclamation_service'),
     ('tiedToTerms', 'tied_to_terms'), ('afterSupply', 'after_supply'), ('fundedBySubsidy', 'funded_by_subsidy'),
     ('supplierIsGrantee', 'supplier_is_grantee'), ('linkedToSupply', 'linked_to_supply'), ('splitStated', 'split_stated'),
     ('appraisalExists', 'appraisal_exists'), ('appraisalSound', 'appraisal_sound'), ('legalSplit', 'legal_split_exception')]
N = [('interestAmount', 'interest_amount'), ('interestBase', 'interest_base'), ('delayDays', 'delay_days'),
     ('declaredBuilding', 'declared_building'), ('apportionedBuilding', 'apportioned_building')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
DATE = re.compile(r'^(\d{4})-(\d{2})-(\d{2})$')

def ymd(s):
    m = DATE.match(s or '')
    return datetime.date(int(m[1]), int(m[2]), int(m[3])) if m else None

def base_date(it, decided):
    ev, bf = ymd(it.get('event_date')), ymd(it.get('before_date'))
    c = [d for d in (ev, bf - datetime.timedelta(days=1) if bf else None) if d]
    return (min(c) if c else ymd(decided)).strftime('%Y%m%d')

rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            facts = [s for _, s, _ in ENUM] + [s for _, s in B + N] + ['tax_period', 'adjust_date']
            why = None
            if it.get('kind') not in KIND: why = 'kind ' + str(it.get('kind'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for s in facts): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f'date := {base_date(it, c["date"])}', f"kind := some {KIND[it['kind']]}"]
            if it.get('authority_position') == 'exclude': f.append('authorityIncludes := false')
            f += [f'{k} := some {m[it[s]]}' for k, s, m in ENUM if it.get(s) in m]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {it[s]}' for k, s in N if isinstance(it.get(s), int) and not isinstance(it.get(s), bool) and it[s] >= 0]
            m = re.match(r'^(\d{4})-([12])$', it.get('tax_period') or '')
            if m: f.append(f'taxPeriod := some {m[1]}{m[2]}')
            if ymd(it.get('adjust_date')): f.append(f"adjustDate := some {ymd(it['adjust_date']).strftime('%Y%m%d')}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
