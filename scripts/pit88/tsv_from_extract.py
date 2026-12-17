"""양도 해당 여부 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환을 쓴다.
사용: python3 scripts/pit88/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙:
- kind가 transfer가 아니거나 holding이 transfer/not_transfer/undetermined가 아닌 쟁점은 건너뛴다.
- holding_reason이 other이고 cause를 뺀 사실 필드가 전부 null인 쟁점은 건너뛴다.
- 같은 사건번호가 여러 파일에 있으면 처음 것만 쓴다.
- 기준일은 event_date, 없으면 선고일. holding undetermined(심리미진 환송)는 기대값 undetermined.
"""
import json, sys
CAUSE = {'sale': '.sale', 'exchange': '.exchange', 'in_kind': '.inKind', 'gift_with_debt': '.giftWithDebt',
         'divorce_division': '.divorceDivision', 'alimony': '.alimony', 'security': '.security',
         'nominee_return': '.nomineeReturn', 'nominee_transfer': '.nomineeTransfer', 'readjustment': '.readjustment',
         'partition': '.partition', 'auction': '.auction', 'expropriation': '.expropriation', 'trust': '.trust', 'other': '.other'}
F = [('forValue', 'for_value'), ('transferred', 'actually_transferred'), ('void', 'contract_void'),
     ('retained', 'proceeds_retained'), ('rescinded', 'rescinded'), ('securitySettled', 'security_settled'),
     ('debtAssumed', 'debt_assumed'), ('ownerTaxed', 'taxpayer_is_owner')]
EXP = {'transfer': 'transfer', 'not_transfer': 'notTransfer', 'undetermined': 'undetermined'}
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        case = c['case'].split(',')[0].strip()
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            why = None
            if it.get('kind') != 'transfer': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in F): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('cause') in CAUSE: f.append(f"cause := some {CAUSE[it['cause']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in F if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
