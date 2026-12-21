"""부가가치세 납세의무자(사업자) 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/vat3/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 taxpayer가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(공급일), 없으면 선고일을 적고 dateIsJudgment := true를 붙인다(규칙은 이때 버전이 갈리는 판단을 유보).
"""
import json, sys, re
B = [('premise', 'premise_business'), ('form', 'business_form'), ('continuous', 'continuous'), ('independent', 'independent'),
     ('groupEntity', 'group_entity'), ('profit', 'profit_motive'), ('registered', 'registered'), ('trust', 'trust'),
     ('securityDisposal', 'security_disposal'), ('designatedDev', 'designated_developer'),
     ('settlorName', 'settlor_name'), ('settlorControl', 'settlor_control')]
AC = {'self': '.self', 'agent': '.agent', 'group': '.group'}
TR = {'settlor': '.settlor', 'trustee': '.trustee', 'beneficiary': '.beneficiary'}
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
D = re.compile(r'^\d{4}-\d{2}-\d{2}$')
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            why = None
            facts_null = (all(it.get(s) is None for _, s in B if s != 'premise_business')
                          and it.get('actor') is None and it.get('trust_role') is None)
            if it.get('kind') != 'taxpayer': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and facts_null: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            ev = it.get('event_date')
            known = isinstance(ev, str) and bool(D.match(ev))
            date = (ev if known else c['date']).replace('-', '')
            f = [f'date := {date}'] + ([] if known else ['dateIsJudgment := true'])
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            if it.get('actor') in AC: f.append(f"actor := some {AC[it['actor']]}")
            ts = it.get('trust_set_date')
            if isinstance(ts, str) and D.match(ts): f.append(f"trustSet := some {ts.replace('-', '')}")
            if it.get('trust_role') in TR: f.append(f"trustRole := some {TR[it['trust_role']]}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('# 부가가치세 납세의무자(사업자) 판례. scripts/vat3/tsv_from_extract.py로 기계 변환.')
print('\n'.join(rows))
