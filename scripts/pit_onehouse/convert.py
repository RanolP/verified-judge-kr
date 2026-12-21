"""사실 추출 JSON(docs/pit_onehouse/facts/<집합>_*.json) → TSV(scripts/pit_onehouse/<집합>.tsv). 기계 변환.

사용: python3 -X utf8 scripts/pit_onehouse/convert.py <집합> "<머리 주석>"

추출 필드를 Lean `Facts` 필드로 일대일로 옮긴다(지침: docs/pit_onehouse/facts_prompt.md). 값은 고치지 않는다.
날짜가 달까지만 있으면 1일, 해만 있으면 1월 1일로 적는다. `about_exemption`이 false인 쟁점은 뺀다.
이 스크립트는 추출 결과가 오기 전에 썼고, 결과를 본 뒤에는 형식 오류 처리 말고는 고치지 않는다.
"""
import sys, json, glob, re, pathlib
name, head = sys.argv[1], sys.argv[2]

def date(s):
    if not isinstance(s, str):
        return None
    m = re.fullmatch(r'(\d{4})(?:-(\d{1,2}))?(?:-(\d{1,2}))?', s.strip())
    if not m:
        return None
    return int(m.group(1)) * 10000 + int(m.group(2) or 1) * 100 + int(m.group(3) or 1)

def b(v): return 'true' if v else 'false'
def ob(v): return 'none' if v is None else f'some {b(v)}'
def od(v):
    d = date(v)
    return 'none' if d is None else f'some {d}'
def num(v): return v if isinstance(v, int) and not isinstance(v, bool) and v >= 0 else None

def other(o):
    p = []
    k = o.get('kind') or 'house'
    if k in ('entitlement', 'presale'): p.append(f'kind := .{k}')
    if o.get('dwelling_structure') is False: p.append('dwellingStructure := false')
    if o.get('used_as_dwelling') is False: p.append('usedAsDwelling := false')
    if date(o.get('approval')): p.append(f'approval := {od(o["approval"])}')
    if date(o.get('acquired')): p.append(f'acquired := {od(o["acquired"])}')
    if 'held' in o and o['held'] is not True: p.append(f'held := {ob(o["held"])}')
    return '{ ' + ', '.join(p) + ' }' if p else '{}'

def special(s):
    t = (s or {}).get('type') or 'none'
    if t == 'temporary_two':
        d = date(s.get('new_acquired'))
        if d is None: return None
        p = [f'newAcquired := {d}']
        if s.get('rebuild_of_own'): p.append('rebuildOfOwn := true')
        if s.get('one_house_before') is False: p.append('oneHouseBefore := false')
        if s.get('both_adjusted'): p.append('bothAdjusted := true')
        if date(s.get('new_contract')): p.append(f'newContract := {od(s["new_contract"])}')
        if s.get('moved_in') is not None: p.append(f'movedIn := {ob(s["moved_in"])}')
        return '.temporaryTwo { ' + ', '.join(p) + ' }'
    if t in ('marriage', 'parent_support'):
        d = date(s.get('date'))
        if d is None: return None
        c = 'marriage' if t == 'marriage' else 'parentSupport'
        return f'.{c} {d} {b(s.get("each_had_one", True))}'
    if t == 'rural':
        return f'.rural {b(s.get("prior_sale"))} {b(s.get("prior_sale_eligible"))}'
    if t == 'other':
        return f'.other {b(s.get("applies"))}'
    return ''

EXP = {'exempt': 'exempt', 'taxable': 'taxable', 'excess_only': 'excessOnly', 'undetermined': 'undetermined'}
rows, skipped, seen = [], [], set()
for fn in sorted(glob.glob(f'docs/pit_onehouse/facts/{name}_*.json'), key=lambda x: int(re.search(r'_(\d+)\.json', x).group(1))):
    for j in json.load(open(fn, encoding='utf-8')):
        for i in j.get('issues') or []:
            iid = f'{j["case"]}-{i.get("id")}'
            if not i.get('about_exemption'):
                continue
            if i.get('expect') not in EXP:
                skipped.append(f'{iid}: expect={i.get("expect")!r}'); continue
            sp = special(i.get('special'))
            if sp is None:
                skipped.append(f'{iid}: 특례 날짜 없음({(i.get("special") or {}).get("type")})'); continue
            if iid in seen:
                skipped.append(f'{iid}: 중복 id'); continue
            seen.add(iid)
            p = []
            c = i.get('citation') or {}
            cp = [f'{k} := some {num(c.get(src))}' for k, src in (('lawBefore', 'law_before_no'), ('decreeBefore', 'decree_before_no')) if num(c.get(src)) is not None]
            if cp: p.append('citation := { ' + ', '.join(cp) + ' }')
            if date(i.get('transfer')): p.append(f'transfer := {od(i["transfer"])}')
            if i.get('household') is False: p.append('household := false')
            if i.get('subject_is_house') is False: p.append('subjectIsHouse := false')
            e = i.get('entitlement')
            if isinstance(e, dict): p.append(f'entitlement := some {{ baseMet := {ob(e.get("base_met"))} }}')
            if date(i.get('subject_acquired')): p.append(f'subjectAcquired := {od(i["subject_acquired"])}')
            if i.get('others'): p.append('others := [' + ', '.join(other(o) for o in i['others']) + ']')
            if num(i.get('holding_months')) is not None: p.append(f'holdingMonths := some {i["holding_months"]}')
            if num(i.get('residence_months')) is not None: p.append(f'residenceMonths := some {i["residence_months"]}')
            if i.get('residence_area'): p.append('residenceArea := true')
            if i.get('period_exception'): p.append('periodException := true')
            if i.get('high_value'): p.append('highValue := true')
            if num(i.get('land_after_expropriation_months')) is not None: p.append(f'landAfterExpropriation := some {i["land_after_expropriation_months"]}')
            if sp: p.append(f'special := {sp}')
            note = re.sub(r'\s+', ' ', (i.get('note') or i.get('summary') or '')).replace('-/', '- /').replace('/-', '/ -').strip()
            rows.append('\t'.join([iid, j['date'].replace('-', ''), ', '.join(p), EXP[i['expect']], note]))
out = pathlib.Path(f'scripts/pit_onehouse/{name}.tsv')
hdr = [f'# {head} 열: id, date, facts, expect, note',
       f'# docs/pit_onehouse/facts/{name}_*.json에서 scripts/pit_onehouse/convert.py로 기계 변환했다. 직접 고치지 않는다.']
hdr += [f'# 변환 제외: {s}' for s in skipped]
out.write_text('\n'.join(hdr + rows) + '\n', encoding='utf-8')
print(f'{out}: {len(rows)} issues, skipped {len(skipped)}')
