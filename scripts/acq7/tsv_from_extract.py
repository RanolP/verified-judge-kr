"""취득세 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증 모두 같은 변환을 쓴다.
사용: python3 scripts/acq7/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙:
- branch가 other이거나 holding이 other인 쟁점은 건너뛴다.
- holding_reason이 other이고 모형 입력 필드(A: price_paid, registered, contract_rescinded, rescinded_before_acquisition, nominee, title_deferred, earlier_acquisition /
  B: ratio_before, ratio_after, at_establishment, actual_control, acquisition_act, property_excluded; 공통 nontaxable)가 전부 null인 쟁점은 건너뛴다(모형 요건에 관한 판단이 없음).
- 기준일: 판결이 '구 지방세법(… 제N호로 개정되기 전의 것)'을 밝혔으면 제N호 시행일 전날, 아니면 event_date, 없으면 선고일.
  제N호 시행일은 data/statutes/지방세법/법률/제105조·제7조/index.tsv에서 찾는다.
- 지분율은 ×100 반올림 자연수.
"""
import json, sys, datetime, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[2]
EFF = {}
for art in ('제105조', '제7조'):
    p = ROOT / 'data/statutes/지방세법/법률' / art / 'index.tsv'
    for line in p.read_text().splitlines()[1:]:
        c = line.split('\t')
        if len(c) >= 3 and c[2]: EFF.setdefault(c[1].lstrip('0'), c[2])
KIND = {'purchase': '.purchase', 'gift': '.gift', 'original': '.original', 'trust': '.trust', 'other': '.other'}
NOM = {'two_party': '.twoParty', 'three_party': '.threeParty', 'contract': '.contract'}
ROLE = {'buyer': '.buyer', 'nominee_holder': '.nomineeHolder', 'nominee_truster': '.nomineeTruster', 'seller': '.seller', 'other': '.other'}
def b(v): return f'some {str(v).lower()}'
rows = []
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        lv = c.get('law_version') or {}
        no = (lv.get('law_promulgation_no') or '').lstrip('0')
        for it in c['issues']:
            iid = f"{c['case'].split(',')[0].strip()}-{it['id']}"
            why = None
            if it['branch'] not in ('A', 'B'): why = 'branch other'
            elif it['holding'] not in ('liable', 'not_liable'): why = 'holding ' + str(it['holding'])
            A = ['A_price_paid', 'A_registered', 'A_contract_rescinded', 'A_rescinded_before_acquisition', 'A_nominee',
                 'A_title_deferred', 'A_earlier_acquisition', 'nontaxable']
            B = ['B_ratio_before', 'B_ratio_after', 'B_at_establishment', 'B_actual_control', 'B_acquisition_act',
                 'B_property_excluded', 'nontaxable']
            if not why and it['holding_reason'] == 'other' and all(it.get(k) is None for k in (A if it['branch'] == 'A' else B)):
                why = '모형 요건 판단 없음'
            if why:
                print('#SKIP', iid, why, (it['summary'] or '')[:60], sep='\t', file=sys.stderr); continue
            date = c['date']
            if no and no in EFF and '전의 것' in (lv.get('law_explicit') or ''):
                d = datetime.date.fromisoformat(EFF[no]) - datetime.timedelta(days=1); date = d.isoformat()
            elif it.get('event_date'): date = it['event_date']
            date = date.replace('-', '')
            f = []
            if it['branch'] == 'A':
                f.append('branch := .acquire')
                if it.get('A_acquisition_kind') in KIND: f.append(f"kind := some {KIND[it['A_acquisition_kind']]}")
                for k, src in [('paid', 'A_price_paid'), ('registered', 'A_registered'), ('rescinded', 'A_contract_rescinded'),
                               ('rescindedBefore', 'A_rescinded_before_acquisition')]:
                    if it.get(src) is not None: f.append(f'{k} := {b(it[src])}')
                if it.get('A_nominee') in NOM: f.append(f"nominee := some {NOM[it['A_nominee']]}")
                if it.get('A_taxpayer_role') in ROLE: f.append(f"role := some {ROLE[it['A_taxpayer_role']]}")
            else:
                f.append('branch := .oligopoly')
                for k, src in [('ratioBefore', 'B_ratio_before'), ('ratioAfter', 'B_ratio_after')]:
                    if isinstance(it.get(src), (int, float)): f.append(f'{k} := some {round(it[src] * 100)}')
                for k, src in [('atEstablishment', 'B_at_establishment'), ('actualControl', 'B_actual_control')]:
                    if it.get(src) is not None: f.append(f'{k} := {b(it[src])}')
            for k, src in [('titleDeferred', 'A_title_deferred'), ('earlierAcquisition', 'A_earlier_acquisition'), ('nontaxable', 'nontaxable'),
                           ('acquisitionAct', 'B_acquisition_act'), ('propertyExcluded', 'B_property_excluded')]:
                if it.get(src) is not None: f.append(f'{k} := {b(it[src])}')
            exp = 'liable' if it['holding'] == 'liable' else 'notLiable'
            note = (it['holding_note'] or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), f'date := {date}, ' + ', '.join(f), exp, note]))
print('\n'.join(rows))
