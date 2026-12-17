"""제2차 납세의무 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환을 쓴다.
사용: python3 scripts/nts39/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙:
- type이 shareholder 또는 business_transferee가 아니거나 holding이 liable/not_liable/undetermined가 아닌 쟁점은 건너뛴다.
- holding_reason이 other이고 사실 필드가 전부 null인 쟁점은 건너뛴다.
- 같은 사건번호가 여러 파일에 있으면 처음 것만 쓴다.
- 기준일: liability_date, 없으면 선고일. 지분율은 ×100 반올림 자연수.
"""
import json, sys
TYPE = {'shareholder': '.shareholder', 'business_transferee': '.transferee'}
B = [('listed', 'corp_listed'), ('nominalOnly', 'nominal_only'), ('actualControl', 'actual_control'),
     ('related', 'group_related'), ('shareholderAtDate', 'shareholder_at_liability_date'),
     ('insufficient', 'insufficient_assets'), ('transferOk', 'transferee_requirements')]
N = [('groupRatio', 'group_ratio'), ('ownRatio', 'own_ratio')]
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
            if it.get('type') not in TYPE: why = 'type ' + str(it.get('type'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(it.get(s) is None for _, s in B + N): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = (it.get('liability_date') or c['date']).replace('-', '')
            f = [f'date := {date}', f"kind := {TYPE[it['type']]}"]
            f += [f'{k} := some {round(it[s] * 100)}' for k, s in N if isinstance(it.get(s), (int, float))]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if it.get(s) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
