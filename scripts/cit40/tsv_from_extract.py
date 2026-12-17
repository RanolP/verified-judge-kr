"""귀속시기 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/cit40/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 timing이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- perspective: 사실 필드가 과세관청 귀속 연도(authority_year)인지, 과세관청이 부인한 납세자 주장 연도(claimed_year)인지.
- 기준일: event_date(과세관청이 귀속시킨 사업연도 말), 없으면 선고일.
"""
import json, sys, re
IT = {'sale_goods': '.saleGoods', 'real_estate': '.realEstate', 'service': '.service', 'interest': '.interest',
      'rent': '.rent', 'loss': '.loss', 'expense': '.expense', 'other': '.other'}
B = [('fixed', 'rights_fixed'), ('statutory', 'statutory_timing'), ('accounting', 'accounting_ok'), ('laterEvent', 'later_event')]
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
            if it.get('kind') != 'timing': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('event_date') or c['date']).replace('-', '')
            f = [f'date := {date}']
            if it.get('perspective') in ('authority_year', 'claimed_year'):
                f.append(f"claimedYear := {'true' if it['perspective'] == 'claimed_year' else 'false'}")
            if it.get('item') in IT: f.append(f"item := some {IT[it['item']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
