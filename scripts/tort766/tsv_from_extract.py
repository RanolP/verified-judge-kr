"""불법행위 소멸시효 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/tort766/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 limitation이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다(lawful = 시효 완성).
- holding_reason이 other이고 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 날짜는 YYYYMMDD 정수. 기준일: act_date, 없으면 선고일.
"""
import json, sys, re
D = [('act', 'act_date'), ('know', 'know_date'), ('claim', 'claim_date'), ('majority', 'majority_date')]
B = [('knowUnknown', 'know_unknown'), ('stateMoney', 'state_money'), ('pastHistory', 'past_history'), ('minorSexual', 'minor_sexual'), ('abuse', 'abuse')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
def ymd(s):
    if not isinstance(s, str): return None
    m = re.match(r'(\d{4})-(\d\d)-(\d\d)', s.strip())
    return m.group(1) + m.group(2) + m.group(3) if m else None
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
            if it.get('kind') != 'limitation': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('holding_reason') == 'other' and all(ymd(it.get(s)) is None for _, s in D) and all(it.get(s) is None for _, s in B): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = ymd(it.get('act_date')) or c['date'].replace('-', '')
            f = [f'date := {date}', f"decided := {c['date'].replace('-', '')}"]
            f += [f'{k} := some {ymd(it[s])}' for k, s in D if ymd(it.get(s))]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
