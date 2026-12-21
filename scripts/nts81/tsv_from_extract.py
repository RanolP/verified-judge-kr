"""세무조사 절차·과세전적부심사 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/nts81/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점과 날짜 보정은 stderr)
- kind가 reaudit/selection/abuse/prenotice/prereview가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- 그 kind의 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 사실 필드는 그 쟁점 kind에 속한 것만 옮긴다(다른 kind 필드에 적힌 값은 버린다).
- 기준일: event_date. 판결이 '구 국세기본법(… 법률 제N호로 개정되기 전의 것)'이라 적었으면 그 개정 시행 전날을 넘지 않게
  한다(구 법 표기 우선). event_date가 없으면 그 시행 전날, 구 법 표기도 없으면 선고일(#DATE 경고).
"""
import json, sys, re
# 국세기본법 개정 법률 번호 → 시행 전날(YYYYMMDD). docs/nts81/versions.md §1.
BEFORE = {5189: 19961229, 5993: 19991231, 6782: 20021217, 7008: 20031229, 7930: 20060427, 8139: 20061231, 8830: 20071231,
          9263: 20081231, 9911: 20091231, 10405: 20101231, 11124: 20111231, 11604: 20121231, 12162: 20131231,
          12848: 20141231, 13552: 20151231, 14382: 20161231, 15220: 20171231, 16097: 20181231, 16841: 20191231,
          17758: 20201231, 18586: 20211231, 19189: 20221231, 19926: 20231231, 20611: 20241231}
REAUDIT = [('priorAudit', 'prior_audit'), ('sameItem', 'same_item'), ('samePeriod', 'same_period'), ('fieldAudit', 'field_audit'),
           ('basedOnReaudit', 'based_on_reaudit'), ('material', 'material'), ('materialObjective', 'material_objective'),
           ('materialNew', 'material_new'), ('counterparty', 'counterparty'), ('multiPeriod', 'multi_period'),
           ('reauditDecision', 'reaudit_decision'), ('bribe', 'bribe'), ('partialAudit', 'partial_audit'), ('sweep', 'sweep'),
           ('dataProcessing', 'data_processing'), ('dataFromOutside', 'data_from_outside'), ('refundCheck', 'refund_check'),
           ('criminalMaterial', 'criminal_material')]
FIELDS = {
    'reaudit': REAUDIT,
    'selection': [('nonCompliance', 'non_compliance'), ('falseTransaction', 'false_transaction'), ('specificTip', 'specific_tip'),
                  ('clearError', 'clear_error'), ('dishonestAnalysis', 'dishonest_analysis'), ('longUnaudited', 'long_unaudited'),
                  ('randomSample', 'random_sample'), ('assessedTax', 'assessed_tax'), ('bribe', 'bribe')],
    'abuse': [('otherPurpose', 'other_purpose')],
    'prenotice': [('prenoticeGiven', 'prenotice_given'), ('prenoticeDate', 'prenotice_date'), ('criminalAudit', 'criminal_audit'),
                  ('evidenceRisk', 'evidence_risk'), ('reauditDecision', 'reaudit_decision')],
    'prereview': [('noticeGiven', 'notice_given'), ('requested', 'requested'), ('decidedBefore', 'decided_before'),
                  ('earlyCollection', 'early_collection'), ('criminalCase', 'criminal_case'), ('criminalRelated', 'criminal_related'),
                  ('limitationEnd', 'limitation_end_date'), ('mutualAgreement', 'mutual_agreement'), ('earlyDecision', 'early_decision'),
                  ('taxAmount', 'tax_amount'), ('noticeExempt', 'notice_exempt'), ('reauditDecision', 'reaudit_decision')],
}
EXP = {'lawful', 'unlawful', 'undetermined'}
DATE = re.compile(r'^(\d{4})-(\d{2})-(\d{2})$')

def ymd(s):
    m = DATE.match(s) if isinstance(s, str) else None
    return int(''.join(m.groups())) if m else None

def lean(v):
    if isinstance(v, bool): return f'some {str(v).lower()}'
    if isinstance(v, int): return f'some {v}'
    d = ymd(v)
    return f'some {d}' if d else None

rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        no = str((c.get('law_version') or {}).get('law_promulgation_no') or '')
        cap = BEFORE.get(int(no)) if no.isdigit() else None
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            kind = it.get('kind')
            why = None
            if kind not in FIELDS: why = 'kind ' + str(kind)
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            else:
                f = [f'{k} := {lean(it.get(s))}' for k, s in FIELDS[kind] if lean(it.get(s))]
                if not f: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            ev = ymd(it.get('event_date'))
            if ev and cap and ev > cap:
                print('#DATE', iid, f'event_date {ev} > 구 법 표기 상한 {cap}: 상한 사용', sep='\t', file=sys.stderr); date = cap
            elif ev: date = ev
            elif cap:
                print('#DATE', iid, f'event_date 없음: 구 법 표기 상한 {cap} 사용', sep='\t', file=sys.stderr); date = cap
            else:
                date = ymd(c['date'])
                print('#DATE', iid, f'event_date·구 법 표기 없음: 선고일 {date} 사용', sep='\t', file=sys.stderr)
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join([f'date := {date}'] + f), it['holding'], note]))
print('\n'.join(rows))
