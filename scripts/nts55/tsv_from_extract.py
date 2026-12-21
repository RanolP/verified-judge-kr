"""조세 불복 전심절차·청구기간·제소기간 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/nts55/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 appeal이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- 사실 필드(tax·event_date·law_version 제외)가 전부 비어 있으면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일(date): event_date, 없으면 claim_filed_date → suit_filed_date → claim_base_date → suit_base_date → disposition_date → known_date.
  판결의 구법 표기('YYYY. M. D. 법률 제N호로 개정되기 전의 것' 또는 '… 개정되어 YYYY. M. D. 시행되기 전의 것')가 있고
  그 개정일(시행일) 전날이 더 이르면 그날을 쓴다(구법 표기 우선). 어느 것도 없으면 date를 적지 않는다. 선고일은 쓰지 않는다.
- 둘째 열은 선고일(표시용).
"""
import json, sys, re, datetime
B = [('objection', 'objection'), ('review', 'review'), ('tribunal', 'tribunal'), ('claimReinvest', 'claim_reinvest'),
     ('claimTimely', 'claim_within_period'), ('extCause', 'ext_cause'), ('suitReinvest', 'suit_reinvest'), ('reclaim', 'reclaim'),
     ('suitTimely', 'suit_within_period'), ('suitTimelyFollowup', 'suit_within_period_followup'),
     ('relatedExhausted', 'related_exhausted'), ('commonGround', 'common_ground')]
D = [('claimBase', 'claim_base_date'), ('claimDecision', 'claim_decision_date'), ('claimFiled', 'claim_filed_date'),
     ('claimFollowup', 'claim_followup_date'), ('extEnd', 'ext_end_date'), ('suitBase', 'suit_base_date'),
     ('suitDecision', 'suit_decision_date'), ('suitFiled', 'suit_filed_date'), ('suitAmended', 'suit_amended_date'),
     ('suitFollowup', 'suit_followup_date'), ('reclaimNotice', 'reclaim_notice_date'), ('known', 'known_date'), ('disposed', 'disposition_date')]
TAX = {'national': '.national', 'local': '.local'}
BY = {'self': '.self', 'co_obligor': '.coObligor', 'other_person': '.otherPerson'}
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
CHAIN = ['event_date', 'claim_filed_date', 'suit_filed_date', 'claim_base_date', 'suit_base_date', 'disposition_date', 'known_date']
DATE = re.compile(r'^\d{4}-\d{2}-\d{2}$')

def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and DATE.match(s) else None

def law_cap(law):
    """구법 표기의 개정일(또는 '시행되기 전'의 시행일) 전날. 없으면 None."""
    s = (law or {}).get('law_explicit') or ''
    m = re.search(r'개정되어\s*(\d{4})\.\s*(\d{1,2})\.\s*(\d{1,2})\.\s*시행되기 전', s) or \
        re.search(r'(\d{4})\.\s*(\d{1,2})\.\s*(\d{1,2})\.\s*법률\s*제\s*\d+호로\s*(?:전문\s*|전부\s*)?개정되기 전', s)
    if not m: return None
    d = datetime.date(int(m[1]), int(m[2]), int(m[3])) - datetime.timedelta(days=1)
    return d.strftime('%Y%m%d')

rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            hol = [h for h in (ymd(x) for x in (it.get('holidays') or [])) if h]
            used = [s for _, s in B if isinstance(it.get(s), bool)] + [s for _, s in D if ymd(it.get(s))] + \
                   (['related_by'] if it.get('related_by') in BY else [])
            why = None
            if it.get('kind') != 'appeal': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif not used: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            date = next((ymd(it.get(k)) for k in CHAIN if ymd(it.get(k))), None)
            cap = law_cap(c.get('law_version'))
            if cap and (date is None or cap < date): date = cap
            f = []
            if date: f.append(f'date := some {date}')
            if it.get('tax') in TAX: f.append(f"tax := some {TAX[it['tax']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {ymd(it[s])}' for k, s in D if ymd(it.get(s))]
            if it.get('related_by') in BY: f.append(f"relatedBy := some {BY[it['related_by']]}")
            if hol: f.append('holidays := [' + ', '.join(hol) + ']')
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
