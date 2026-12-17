"""명의신탁 증여의제 추출 JSON → TSV(id, date, facts, expect, note). 규칙 고정 뒤 검증·hold-out에 기계적으로 쓴다.
사용: python3 scripts/gift45/tsv_from_extract.py <extract.json> [<extract.json> ...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙(보정용 코딩 관례를 그대로 옮김):
- property·registration_date·owner_differs·trust_agreement·tax_avoidance_purpose·re_trust를 해당 필드로 옮긴다.
- security_transfer=true(양도담보 등)는 명의신탁이 아니므로 ownerDiffers := some false.
- 파기환송이고 holding_reason이 가리키는 요소(no_trust→ownerDiffers, no_agreement→agreement)가 null이면 그 요소를 미정(none)으로,
  기대값을 undetermined로 한다. 조세회피목적이 null인 파기환송(no_avoidance_purpose)도 기대값 undetermined(모형은 추정으로 deemed).
- holding이 other인 쟁점은 건너뛴다.
"""
import json, sys
PROP = {'stock': '.stock', 'real_estate': '.realEstate', 'other_registered': '.otherRegistered', 'unregistered': '.unregistered'}
def ob(v): return f'some {str(v).lower()}'
rows = []
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        for it in c['issues']:
            iid = f"{c['case'].split(',')[0].strip()}-{it['id']}"
            if it['holding'] not in ('deemed', 'not_deemed'):
                print('#SKIP', iid, it['holding'], (it['summary'] or '')[:60], sep='\t', file=sys.stderr); continue
            f = []
            p = PROP.get(it.get('property_kind'))
            if p and p != '.stock': f.append(f'property := {p}')
            if it.get('registration_date'): f.append(f"date := some {it['registration_date'].replace('-', '')}")
            remand = c['outcome'] == '파기환송'
            reason = it['holding_reason']
            exp = 'deemed' if it['holding'] == 'deemed' else 'notDeemed'
            od, ag, tx = it.get('owner_differs'), it.get('trust_agreement'), it.get('tax_avoidance_purpose')
            if it.get('security_transfer') is True: od = False
            if od is False: f.append('ownerDiffers := some false')
            elif od is None and remand and reason == 'no_trust': f.append('ownerDiffers := none'); exp = 'undetermined'
            if ag is False: f.append('agreement := some false')
            elif ag is None and remand and reason == 'no_agreement': f.append('agreement := none'); exp = 'undetermined'
            if tx is not None: f.append(f'avoidance := {ob(tx)}')
            elif remand and reason == 'no_avoidance_purpose': exp = 'undetermined'
            if it.get('re_trust') is True: f.append('sameTrustRelation := true')
            note = (it['holding_note'] or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f) or 'property := .stock', exp, note]))
print('\n'.join(rows))
