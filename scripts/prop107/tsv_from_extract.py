"""재산세 납세의무자 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환을 쓴다.
사용: python3 scripts/prop107/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙:
- kind가 taxpayer가 아니거나 holding이 liable/not_liable/undetermined가 아닌 쟁점은 건너뛴다.
- holding_reason이 other이고 사실 필드(지위 제외)가 전부 null인 쟁점은 건너뛴다(특칙 조항만 다툰 쟁점).
- 같은 사건번호가 여러 파일에 있으면 처음 것만 쓴다.
- 기준일: base_date, 없으면 선고일.
"""
import json, sys
ROLE = {'registered_owner': '.registeredOwner', 'buyer': '.buyer', 'seller': '.seller', 'trustee': '.trustee',
        'truster': '.truster', 'nominee_holder': '.nomineeHolder', 'nominee_truster': '.nomineeTruster',
        'heir': '.heir', 'user': '.user', 'other': '.other'}
B = [('registeredOwner', 'registered_owner'), ('actualOwner', 'actual_owner'), ('paid', 'price_paid_before_base'),
     ('trust', 'trust_property'), ('reported', 'change_reported'), ('ownerUnknown', 'owner_unknown'),
     ('inheritanceUnregistered', 'inheritance_unregistered')]
EXP = {'liable': 'liable', 'not_liable': 'notLiable', 'undetermined': 'undetermined'}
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
            if it.get('kind') != 'taxpayer': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('base_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('taxpayer_role') in ROLE: f.append(f"role := some {ROLE[it['taxpayer_role']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
