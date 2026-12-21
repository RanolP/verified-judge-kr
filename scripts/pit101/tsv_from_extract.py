"""소득세법 부당행위계산 부인 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/pit101/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 unfair가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(거래일), 없으면 선고일. law_version.law_before_date가 있으면 lawBefore로 넘긴다(버전 선택은 Lean이 한다).
- 증여 후 양도의 resale은 event_date가 있을 때만 넘긴다.
"""
import json, sys, re
INC = {'interest': '.interest', 'dividend': '.dividend', 'rental': '.rental', 'business': '.business', 'employment': '.employment',
       'other_income': '.otherIncome', 'forestry': '.forestry', 'transfer': '.transfer', 'other': '.other'}
DEAL = {'low_price_transfer': '.lowTransfer', 'high_price_purchase': '.highPurchase', 'free_or_low_provision': '.lowProvision',
        'high_rate_borrowing': '.highBorrowing', 'no_yield_asset': '.noYield', 'gift_then_transfer': '.giftResale', 'other': '.other'}
REL = {'relative': '.relative', 'employee': '.employee', 'dependent': '.dependent', 'corp_by_share': '.corpShare',
       'corp_representative': '.corpRep', 'nonprofit': '.nonprofit', 'sub_corp': '.subCorp', 'unrelated': '.unrelated', 'other': '.other'}
MKT = {'proven': '.proven', 'not_proven': '.notProven', 'remanded': '.remanded'}
ENUM = [('income', 'income_type', INC), ('deal', 'deal_type', DEAL), ('relation', 'relation', REL), ('market', 'market_value_status', MKT)]
B = [('ownHolds', 'own_holds_shares'), ('relatedFound', 'related_found'), ('unfavorable', 'price_unfavorable'), ('free', 'free_of_charge'),
     ('thresholdMet', 'threshold_met'), ('listed', 'listed_share'), ('assessedExceeds', 'assessed_exceeds_court_value'),
     ('rational', 'economically_rational'), ('jointBusiness', 'joint_business_internal'), ('linealHome', 'lineal_home_use'),
     ('corpCleared', 'corp_side_cleared'), ('fraud', 'fraudulent_means'), ('withinPeriod', 'within_period'),
     ('carryover', 'carryover_basis_applies'), ('taxReduced', 'tax_reduced'), ('proceedsToDonee', 'proceeds_to_donee')]
N = [('price', 'deal_price_won'), ('marketValue', 'market_value_won'), ('assessedValue', 'assessed_value_won'),
     ('doneeTax', 'donee_tax_won'), ('donorTax', 'donor_tax_won')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None
def num(x):
    return int(x) if isinstance(x, (int, float)) and not isinstance(x, bool) and x >= 0 else None
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        lb = ymd((c.get('law_version') or {}).get('law_before_date'))
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            why = None
            fact_keys = [s for _, s, _ in ENUM] + [s for _, s in B] + [s for _, s in N] + ['group_share_pct', 'gift_date']
            if it.get('kind') != 'unfair': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif all(it.get(s) is None for s in fact_keys): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            ev = ymd(it.get('event_date'))
            f = [f"date := {ev or c['date'].replace('-', '')}"]
            if lb: f.append(f'lawBefore := some {lb}')
            f += [f'{k} := some {m[it[s]]}' for k, s, m in ENUM if it.get(s) in m]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {num(it[s])}' for k, s in N if num(it.get(s)) is not None]
            if it.get('unit_only') is True: f.append('unitOnly := true')
            if num(it.get('group_share_pct')) is not None or isinstance(it.get('group_share_pct'), float):
                f.append(f"groupShareBp := some {round(float(it['group_share_pct']) * 100)}")
            if ymd(it.get('gift_date')): f.append(f"giftDate := some {ymd(it['gift_date'])}")
            if it.get('deal_type') == 'gift_then_transfer' and ev: f.append(f'resale := some {ev}')
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
