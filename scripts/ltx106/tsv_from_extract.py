"""토지 과세대상 구분 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/ltx106/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 class가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- land가 없으면 건너뛴다(규칙이 판단할 사실이 없음). 같은 사건번호는 처음 것만.
- 기준일: event_date(과세기준일). 없으면 판결이 적용한 구 시행령(없으면 구 법)의 '개정되기 전' 공포일의 전날
  (law_version.decree_before_date - 1일, 그 버전이 시행 중이던 마지막 날). 둘 다 없으면 건너뛴다. 선고일은 쓰지 않는다.
- assessed_class가 없으면 적지 않는다(Lean 기본값 종합합산).
"""
import json, sys, re, datetime
CLS = {'general': '.general', 'special': '.special', 'separate': '.separate'}
LAND = {'building': '.building', 'farmland': '.farmland', 'forest': '.forest', 'factory': '.factory', 'power': '.power',
        'listed_special': '.listedSpecial', 'listed_separate': '.listedSeparate', 'bare': '.bare'}
ENUM = [('zone', 'zone', {'exclusive_residential': '.exclusiveResidential', 'commercial': '.commercial', 'general_residential': '.generalResidential',
                          'industrial': '.industrial', 'green': '.green', 'unplanned': '.unplanned', 'non_urban': '.nonUrban'}),
        ('owner', 'owner', {'individual': '.individual', 'farm_corp': '.farmCorp', 'clan': '.clan', 'welfare': '.welfare',
                            'rural_corp': '.ruralCorp', 'reclaim_corp': '.reclaimCorp', 'other': '.other'}),
        ('forestKind', 'forest_kind', {'managed': '.managed', 'heritage': '.heritage', 'park': '.park', 'clan': '.clan',
                                       'restricted': '.restricted', 'water_source': '.waterSource', 'none': '.none'}),
        ('acq', 'acquisition', {'inherit': '.inherit', 'merger': '.merger', 'other': '.other'}),
        ('approval', 'power_approval', {'approved': '.approved', 'exempt': '.exempt', 'pre_act': '.preAct', 'none': '.none'}),
        ('siteUse', 'site_use', {'facility': '.facility', 'indispensable': '.indispensable', 'related': '.related'})]
BOOL = [('completed', 'completed'), ('construction', 'under_construction'), ('haltJustified', 'halt_justified'), ('periodExpired', 'period_expired'),
        ('permitted', 'permitted'), ('ratioBelow', 'value_ratio_below'), ('residential', 'residential'), ('farmed', 'actually_farmed'),
        ('residentFarmer', 'resident_farmer'), ('urban', 'urban'), ('greenZone', 'green_zone'), ('manufacturing', 'manufacturing'),
        ('sepZone', 'separate_zone'), ('withinStd', 'within_standard_area'), ('itemSubject', 'item_subject'), ('itemUse', 'item_use')]
NAT = [('haltMonths', 'halt_months'), ('bldgValue', 'building_value'), ('landValue', 'land_value'), ('floorArea', 'floor_area'), ('landArea', 'land_area')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
ISO = re.compile(r'^\d{4}-\d{2}-\d{2}$')

def base_date(c, it):
    d = it.get('event_date')
    if isinstance(d, str) and ISO.match(d): return d.replace('-', '')
    b = (c.get('law_version') or {}).get('decree_before_date')
    if isinstance(b, str) and ISO.match(b):
        return (datetime.date.fromisoformat(b) - datetime.timedelta(days=1)).strftime('%Y%m%d')
    return None

rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            date = base_date(c, it)
            why = None
            if it.get('kind') != 'class': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('land') not in LAND: why = 'land 없음'
            elif date is None: why = '기준일 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f'date := {date}']
            if it.get('assessed_class') in CLS: f.append(f"assessed := {CLS[it['assessed_class']]}")
            f.append(f"land := some {LAND[it['land']]}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in BOOL if isinstance(it.get(s), bool)]
            f += [f'{k} := some {int(it[s])}' for k, s in NAT if isinstance(it.get(s), (int, float)) and not isinstance(it.get(s), bool) and it[s] >= 0]
            f += [f'{k} := some {m[it[s]]}' for k, s, m in ENUM if it.get(s) in m]
            o = it.get('owned_since')
            if isinstance(o, str) and ISO.match(o): f.append(f"ownedSince := some {o.replace('-', '')}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
