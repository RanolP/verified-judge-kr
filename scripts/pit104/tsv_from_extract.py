"""양도소득세 세율 구분 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/pit104/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 rate가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- applied가 모델의 세율 구분(APPLIED)이 아니면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일(Facts.date): event_date(양도일). 없으면 '구 법(… 개정되기 전의 것)'의 공포번호로 그 버전이 마지막으로 적용된 날(LAST_DAY).
  둘 다 없으면 date를 적지 않는다(규칙은 시행 시기 요건을 다툼 없는 것으로 본다). 선고일은 쓰지 않는다.
- TSV 둘째 열은 선고일(표시용)이다.
"""
import json, sys, re
APPLIED = {'unregistered': '.unregistered', 'short_term': '.shortTerm', 'nonbusiness_land': '.nonBusinessLand',
           'multi_house': '.multiHouse', 'share_general': '.shareGeneral', 'foreign_asset': '.foreignAsset'}
ASSET = {'real_estate': '.realEstate', 'acquire_right': '.acquireRight', 'other_real_right': '.otherRealRight',
         'domestic_share': '.domesticShare', 'foreign_share': '.foreignShare', 'other': '.other'}
EXCL = {'installment': '.installment', 'legal_bar': '.legalBar', 'farmland': '.farmland', 'unpermitted_house': '.unpermittedHouse',
        'inherited_public': '.inheritedPublic', 'urban_dev': '.urbanDev', 'reserved_land': '.reservedLand'}
HOLD = {'under1y': '.under1y', '1to2y': '.y1to2', 'over2y': '.over2y'}
SUCC = {'inheritance': '.inheritance', 'spouse_gift': '.spouseGift'}
ENUMS = [('applied', 'applied', APPLIED), ('asset', 'asset', ASSET), ('exclusion', 'statutory_exclusion', EXCL),
         ('succession', 'succession', SUCC), ('holdClass', 'holding_class', HOLD), ('appliedHold', 'applied_holding', HOLD)]
BOOLS = [('registered', 'acq_registered'), ('regFeasible', 'reg_feasible'), ('unavoidable', 'unavoidable'), ('housing', 'is_housing'),
         ('useMet', 'land_use_met'), ('excuse', 'excuse_ground'), ('excuseDecedent', 'excuse_under_decedent'),
         ('otherPartNonBiz', 'other_part_nonbusiness'), ('transferredSpecial', 'transferred_special'),
         ('tempReplacement', 'temporary_replacement'), ('regulatedArea', 'regulated_area'), ('sme', 'sme'), ('major', 'major_shareholder')]
NATS = [('appliedRate', 'applied_rate'), ('threshold', 'applied_house_threshold'), ('houses', 'house_count'),
        ('generalHouses', 'general_house_count'), ('spouseHouses', 'spouse_house_count')]
DATES = [('acqDate', 'acquisition_date'), ('predAcqDate', 'predecessor_acq_date'), ('marriageDate', 'marriage_date')]
# '(공포번호)로 개정되기 전의 것' → 그 개정법 시행 전날(docs/pit104/versions.md, data/statutes/소득세법/법률/제104조/index.tsv의 시행일자).
LAST_DAY = {3271: 19801231, 4019: 19881231, 4281: 19901231, 4661: 19931231, 4803: 19951231, 5191: 19961231, 5580: 19981231,
            6051: 19991231, 6292: 20001231, 6557: 20011231, 6781: 20021217, 7006: 20031231, 7319: 20041231, 7837: 20051231,
            8144: 20061231, 8825: 20071231, 9270: 20081231, 9672: 20090520, 9774: 20090608, 9897: 20091231, 10408: 20101231,
            11146: 20111231, 11611: 20121231, 12169: 20131231, 12852: 20141231, 13558: 20151231, 14389: 20161231,
            15225: 20171231, 16104: 20181231, 16834: 20191231, 17477: 20201231, 17757: 20201231, 19196: 20221231, 20615: 20241231}
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}

def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None

def nat(v):
    if isinstance(v, bool): return None
    if isinstance(v, (int, float)) and v >= 0 and int(v) == v: return int(v)
    if isinstance(v, str) and v.strip().isdigit(): return int(v.strip())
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
            why = None
            if it.get('kind') != 'rate': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('applied') not in APPLIED: why = 'applied ' + str(it.get('applied'))
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = []
            date = ymd(it.get('event_date'))
            if date is None:
                no = nat((c.get('law_version') or {}).get('law_promulgation_no'))
                if no in LAST_DAY: date = str(LAST_DAY[no])
            if date is not None: f.append(f'date := some {date}')
            for k, s, m in ENUMS:
                if it.get(s) in m: f.append(f'{k} := some {m[it[s]]}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in BOOLS if isinstance(it.get(s), bool)]
            f += [f'{k} := some {nat(it.get(s))}' for k, s in NATS if nat(it.get(s)) is not None]
            f += [f'{k} := some {ymd(it.get(s))}' for k, s in DATES if ymd(it.get(s))]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
