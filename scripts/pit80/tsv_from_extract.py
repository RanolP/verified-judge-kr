"""추계과세 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/pit80/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 estimate가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(과세기간 종료일). 없으면 date 필드를 넣지 않는다(선고일을 쓰지 않는다). TSV 둘째 열은 선고일.
"""
import json, sys, re
TAX = {'income': '.income', 'corporate': '.corporate'}
METHOD = {'standard_rate': '.standardRate', 'base_expense_rate': '.baseExpenseRate', 'simple_expense_rate': '.simpleExpenseRate',
          'peer': '.peer', 'revenue_statutory': '.revenueStatutory', 'revenue_own_ratio': '.revenueOwnRatio', 'on_site': '.onSite',
          'nts_other': '.ntsOther', 'non_statutory': '.nonStatutory'}
IND = {'ga': '.ga', 'na': '.na', 'da': '.da'}
B = [('byEstimate', 'by_estimate'), ('booksMissing', 'books_missing'), ('falseByScale', 'false_by_scale'), ('falseByUsage', 'false_by_usage'),
     ('otherEvidence', 'other_evidence'), ('supplementTried', 'supplement_tried'), ('clearlyFutile', 'clearly_futile'),
     ('writtenReview', 'written_review'), ('obviousError', 'obvious_error'), ('mixed', 'mixed'), ('expenseOnly', 'expense_only'),
     ('peerCondition', 'peer_condition'), ('perStatute', 'method_per_statute'), ('reasonable', 'method_reasonable'),
     ('newBusiness', 'new_business'), ('excluded', 'simple_excluded')]
N = [('prevRevenue', 'prev_revenue'), ('curRevenue', 'cur_revenue')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
def isnat(v): return isinstance(v, int) and not isinstance(v, bool) and v >= 0
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            f = []
            ev = it.get('event_date')
            if isinstance(ev, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', ev): f.append(f"date := some {ev.replace('-', '')}")
            if it.get('tax') in TAX: f.append(f"tax := some {TAX[it['tax']]}")
            g = [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            if it.get('method') in METHOD: g.append(f"method := some {METHOD[it['method']]}")
            if it.get('industry_group') in IND: g.append(f"industry := some {IND[it['industry_group']]}")
            g += [f'{k} := some {it[s]}' for k, s in N if isnat(it.get(s))]
            why = None
            if it.get('kind') != 'estimate': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif not g: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f + g), EXP[it['holding']], note]))
print('\n'.join(rows))
