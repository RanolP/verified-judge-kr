"""조세소송의 대상 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/adm19/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 target이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- sued_act가 목록에 없으면(null 포함) 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(다투는 행위가 있은 날), 없으면 선고일. writeoff_date는 있으면 그대로 옮긴다.
"""
import json, sys, re
ACT = {'assessment': '.assessment', 'increase': '.increase', 'decrease': '.decrease', 'refusal': '.refusal',
       'refund_decision': '.refundDecision', 'income_notice': '.incomeNotice', 'audit_decision': '.auditDecision',
       'writeoff': '.writeoff', 'writeoff_cancel': '.writeoffCancel', 'auction_notice': '.auctionNotice', 'other_act': '.other'}
B = [('actExists', 'act_exists'), ('byAuthority', 'by_authority'), ('laterIncrease', 'later_increase'),
     ('separateUnit', 'later_separate_unit'), ('laterDecrease', 'later_decrease'), ('partCancelled', 'sued_part_cancelled'),
     ('dutyArises', 'duty_arises'), ('internalStep', 'internal_step')]
BASIS = {'statute': '.statute', 'recognized': '.recognized', 'none': '.absent'}
REC = {'withholder': '.withholder', 'earner': '.earner'}
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None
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
            if it.get('kind') != 'target': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('sued_act') not in ACT: why = 'sued_act 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f"date := {ymd(it.get('event_date')) or c['date'].replace('-', '')}", f"act := some {ACT[it['sued_act']]}"]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            if it.get('application_basis') in BASIS: f.append(f"basis := some {BASIS[it['application_basis']]}")
            if it.get('notice_recipient') in REC: f.append(f"recipient := some {REC[it['notice_recipient']]}")
            if ymd(it.get('writeoff_date')): f.append(f"writeoffDate := some {ymd(it['writeoff_date'])}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
