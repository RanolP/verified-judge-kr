"""재화의 공급 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환을 쓴다.
사용: python3 scripts/vat6/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙:
- kind가 supply가 아니거나 holding이 supply/not_supply/undetermined가 아닌 쟁점은 건너뛴다.
- holding_reason이 other이고 사실 필드(거래 유형 제외)가 전부 null인 쟁점은 건너뛴다.
- 같은 사건번호가 여러 파일에 있으면 처음 것만 쓴다. 병합 사건번호는 첫 번호만 쓴다.
- 기준일: event_date, 없으면 선고일.
"""
import json, sys, re
CAUSE = {'sale': '.sale', 'business_transfer': '.businessTransfer', 'auction': '.auction', 'expropriation': '.expropriation',
         'security': '.security', 'self_supply': '.selfSupply', 'closure_remaining': '.closureRemaining',
         'in_kind': '.inKind', 'trust': '.trust', 'compensation': '.compensation', 'other': '.other'}
B = [('business', 'supplier_is_business'), ('consideration', 'for_consideration'),
     ('comprehensive', 'comprehensive_succession'), ('transfereeTaxable', 'transferee_taxable'),
     ('proxyPayment', 'proxy_payment'), ('inputDeducted', 'input_tax_deducted')]
EXP = {'supply': 'supply', 'not_supply': 'notSupply', 'undetermined': 'undetermined'}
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
            if it.get('kind') != 'supply': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('cause') in CAUSE: f.append(f"cause := some {CAUSE[it['cause']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
