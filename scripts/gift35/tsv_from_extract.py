"""저가양수·고가양도 증여 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환을 쓴다.
사용: python3 scripts/gift35/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙:
- kind가 low_high가 아니거나 holding이 taxable/not_taxable/undetermined가 아닌 쟁점은 건너뛴다.
- holding_reason이 other이고 사실 필드(방향·금액 제외)가 전부 null인 쟁점은 건너뛴다.
- 같은 사건번호가 여러 파일에 있으면 처음 것만 쓴다. 금액은 원(또는 주당 원) 정수.
- 기준일: event_date, 없으면 선고일.
"""
import json, sys, re
DIR = {'low_purchase': '.lowPurchase', 'high_sale': '.highSale'}
B = [('related', 'related'), ('justifiable', 'justifiable_reason'), ('valueEstablished', 'market_value_established'),
     ('excluded', 'is_public_auction_or_listed')]
N = [('marketValue', 'market_value'), ('price', 'price')]
EXP = {'taxable': 'taxable', 'not_taxable': 'notTaxable', 'undetermined': 'undetermined'}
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
            if it.get('kind') != 'low_high': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('direction') in DIR: f.append(f"direction := some {DIR[it['direction']]}")
            f += [f'{k} := some {int(round(it[s]))}' for k, s in N if isinstance(it.get(s), (int, float))]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
