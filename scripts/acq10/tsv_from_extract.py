"""취득세 과세표준 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/acq10/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 method/scope가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- method인데 basis_used가 없고 scope인데 cost_item·cost_relation·disposition_includes가 모두 없으면(사실 필드 없음) 건너뛴다.
- 같은 사건번호는 처음 것만.
- 기준일: 판결이 '구 법(… 법률 제N호로 개정되기 전의 것)'·'구 시행령(… 대통령령 제N호로 …)'을 밝혔으면
  그 공포번호의 시행일 전날(둘 다 있으면 이른 쪽), 없으면 event_date(취득일), 그것도 없으면 선고일.
  공포번호→시행일은 scripts/acq10/law_dates.tsv(legalize-kr 지방세법 법률·시행령 이력에서 기계 추출).
"""
import json, sys, re, os, datetime
LD = {}
for ln in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'law_dates.tsv'), encoding='utf-8'):
    p = ln.rstrip('\n').split('\t')
    if len(p) == 4 and p[1].isdigit():
        LD[(p[0], int(p[1]))] = p[3]
def snake(s):
    a = s.split('_'); return a[0] + ''.join(x.capitalize() for x in a[1:])
ENUM = {'acqType': ('acq_type', {}), 'basis': ('basis_used', {}), 'proof': ('proof_source', {'import': 'importGoods', 'none': 'noProof'}),
        'priceYear': ('price_year_used', {}), 'item': ('cost_item', {}), 'relation': ('cost_relation', {})}
BOOL = [('corp', 'acquirer_is_corp'), ('installment', 'installment'), ('reportFiled', 'transaction_report_filed'),
        ('reportVerified', 'report_verified'), ('simpleExchange', 'simple_exchange'), ('unfair', 'unfair_related_party'),
        ('unverifiable', 'actual_unverifiable'), ('noticedAtAcq', 'price_noticed_at_acq'), ('beforeAcq', 'cost_before_acq'),
        ('included', 'disposition_includes')]
NAT = [('reported', 'reported_value'), ('standard', 'standard_value'), ('actual', 'actual_value')]
ORDER = ['acqType', 'corp', 'installment', 'basis', 'proof', 'reportFiled', 'reportVerified', 'simpleExchange', 'unfair', 'unverifiable',
         'reported', 'standard', 'actual', 'noticedAtAcq', 'priceYear', 'item', 'relation', 'beforeAcq', 'included']
EXP = ('lawful', 'unlawful', 'undetermined')
def prev_day(d):
    return (datetime.date.fromisoformat(d) - datetime.timedelta(days=1)).strftime('%Y%m%d')
def base_date(c, it):
    lv = c.get('law_version') or {}
    ds = []
    for kind, key in (('법률', 'law_promulgation_no'), ('시행령', 'decree_promulgation_no')):
        n = lv.get(key)
        if isinstance(n, int):
            if (kind, n) in LD: ds.append(prev_day(LD[(kind, n)]))
            else: print('#WARN', c['case'], f'{kind} 제{n}호 시행일 모름', sep='\t', file=sys.stderr)
    if ds: return min(ds)
    return (it.get('event_date') or c['date']).replace('-', '')
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            k = it.get('kind')
            why = None
            if k not in ('method', 'scope'): why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif k == 'method' and it.get('basis_used') is None: why = '사실 필드 없음'
            elif k == 'scope' and all(it.get(s) is None for s in ('cost_item', 'cost_relation', 'disposition_includes')): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            v = {}
            for f, (s, m) in ENUM.items():
                if isinstance(it.get(s), str): v[f] = 'some .' + m.get(it[s], snake(it[s]))
            for f, s in BOOL:
                if isinstance(it.get(s), bool): v[f] = 'some ' + str(it[s]).lower()
            for f, s in NAT:
                if isinstance(it.get(s), int) and not isinstance(it.get(s), bool): v[f] = f'some {it[s]}'
            fs = [f'date := {base_date(c, it)}', f'kind := .{k}'] + [f'{f} := {v[f]}' for f in ORDER if f in v]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(fs), it['holding'], note]))
print('\n'.join(rows))
