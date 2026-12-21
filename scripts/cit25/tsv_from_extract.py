"""접대비·기부금 손금불산입 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/cit25/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 entertainment/donation/limit이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- claim이 없으면 kind로 채운다(entertainment·limit → entertainment). donation인데 claim이 없으면 건너뛴다.
- 같은 사건번호는 처음 것만. 기준일: event_date(지출일), 없으면 선고일.
"""
import json, sys, re
CLAIM = {'entertainment': '.entertainment', 'non_deductible_donation': '.nonDeductible',
         'donation_over_limit': '.overLimit', 'not_donation': '.notDonation'}
RECIP = {'business_party': '.businessParty', 'public_at_large': '.publicAtLarge', 'own_employee': '.ownEmployee', 'outsider': '.outsider'}
DONEE = {'statutory': '.statutory', 'designated': '.designated', 'other': '.other'}
MODE = {'gift': '.gift', 'low_sale': '.lowSale', 'high_purchase': '.highPurchase'}
TRI = {True: '.yes', False: '.no', 'unresolved': '.unresolved'}
B = [('gratuitous', 'gratuitous'), ('business', 'business_related'), ('goodwill', 'purpose_goodwill'), ('salesDirect', 'sales_direct'),
     ('bizDirect', 'business_direct'), ('related', 'related_party'), ('outside', 'outside_normal'), ('justified', 'justified'), ('sme', 'sme')]
N = [('price', 'price'), ('fmv', 'market_value'), ('normal', 'normal_price'), ('spent', 'spent'), ('revenue', 'revenue'),
     ('relatedRevenue', 'related_revenue'), ('months', 'months'), ('donated', 'donated'), ('incomeBase', 'income_base'), ('disallowed', 'disallowed')]
EXP = {'lawful', 'unlawful', 'undetermined'}
def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None
def nat(v):
    if isinstance(v, bool) or v is None: return None
    if isinstance(v, (int, float)) and v >= 0: return int(round(v))
    return None
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            kind, claim = it.get('kind'), it.get('claim')
            if claim not in CLAIM and kind in ('entertainment', 'limit'): claim = 'entertainment'
            why = None
            if kind not in ('entertainment', 'donation', 'limit'): why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif claim not in CLAIM: why = 'claim 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f"date := {ymd(it.get('event_date')) or c['date'].replace('-', '')}"]
            if ymd(it.get('fy_start')): f.append(f"fyStart := some {ymd(it['fy_start'])}")
            f.append(f'claim := some {CLAIM[claim]}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B[:2] if isinstance(it.get(s), bool)]
            if it.get('recipient') in RECIP: f.append(f"recipient := some {RECIP[it['recipient']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B[2:4] if isinstance(it.get(s), bool)]
            oc = it.get('ordinary_cost')
            if isinstance(oc, bool) or oc == 'unresolved': f.append(f'ordinary := some {TRI[oc]}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B[4:6] if isinstance(it.get(s), bool)]
            if it.get('donee') in DONEE: f.append(f"donee := some {DONEE[it['donee']]}")
            if it.get('mode') in MODE: f.append(f"mode := some {MODE[it['mode']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B[6:] if isinstance(it.get(s), bool)]
            f += [f'{k} := some {nat(it.get(s))}' for k, s in N if nat(it.get(s)) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), it['holding'], note]))
print('\n'.join(rows))
