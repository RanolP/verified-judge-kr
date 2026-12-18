"""주택임대차 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/lease3/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 opposability/priority/small이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
  (lawful = 임차인이 그 권리를 주장할 수 있음)
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(small은 최선순위 담보물권 설정일, 그 밖은 대항요건 구비일), 없으면 선고일.
"""
import json, sys, re
KD = {'opposability': '.opposability', 'priority': '.priority', 'small': '.small'}
RG = {'seoul': '.seoul', 'overcrowded': '.overcrowded', 'metro_city': '.metroCity', 'other': '.other'}
B = [('genuine', 'genuine_lease'), ('delivered', 'delivered'), ('registration', 'resident_registration'), ('maintained', 'maintained'),
     ('beforeSenior', 'before_senior'), ('fixedDate', 'fixed_date'), ('claimFiled', 'claim_filed'), ('smallByCourt', 'small_by_court'),
     ('beforeAuction', 'before_auction_reg')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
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
            if it.get('kind') not in KD: why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}', f"kind := {KD[it['kind']]}"]
            if it.get('region') in RG: f.append(f"region := some {RG[it['region']]}")
            if isinstance(it.get('deposit_won'), (int, float)) and it['deposit_won'] >= 0: f.append(f"deposit := some {int(it['deposit_won'])}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
