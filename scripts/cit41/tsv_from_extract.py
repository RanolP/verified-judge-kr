"""법인의 자산 취득가액 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증 모두 같은 변환.
사용: python3 scripts/cit41/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 cost가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- method·tax_basis·item·allocation·tax_value가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 버전 기준일(date): surtax가 true이고 disposal_date가 있으면 양도일. 아니면
  표기일 = 시행령 '(… 개정되기 전의 것)'의 개정 공포일 하루 전(없으면 법률 표기가 1999-01-01 전일 때만 그 하루 전),
  취득일(event_date)이 표기일 이하이면 취득일, 표기일보다 뒤이면 표기일(판례 표기 우선), 표기가 없으면 취득일,
  둘 다 없으면 date를 적지 않는다(규칙이 구간별로 판단). 선고일은 쓰지 않는다.
"""
import json, sys, re, datetime
ME = {'purchase': '.purchase', 'self_made': '.selfMade', 'in_kind_asset': '.inKindAsset', 'in_kind_share': '.inKindShare',
      'merger_share': '.mergerShare', 'debt_swap': '.debtSwap', 'other': '.other'}
BA = {'price': '.price', 'fmv_acquired': '.fmvAcquired', 'fmv_given': '.fmvGiven', 'book_given': '.bookGiven', 'prior_book': '.priorBook',
      'book_recorded': '.bookRecorded', 'transferor_book': '.transferorBook', 'counterparty_cost': '.counterpartyCost', 'other': '.other'}
IT = {'cost': '.cost', 'incidental': '.incidental', 'installment_interest': '.installmentInterest', 'construction_interest': '.constructionInterest',
      'deemed_dividend': '.deemedDividend', 'excess_over_fmv': '.excessOverFmv', 'capex': '.capex'}
AL = {'value': '.value', 'uniform': '.uniform', 'other': '.other'}
RO = {'income': '.income', 'deduction': '.deduction'}
ENUM = [('method', 'method', ME), ('basis', 'tax_basis', BA), ('allocation', 'allocation', AL), ('item', 'item', IT), ('role', 'cost_role', RO)]
B = [('surtax', 'surtax'), ('fmvShown', 'fmv_shown'), ('qualified', 'qualified'), ('bookExceedsFmv', 'book_exceeds_fmv'),
     ('landBuilding', 'land_building'), ('taxIncluded', 'tax_included'), ('assetExists', 'asset_exists'),
     ('forAcquisition', 'for_acquisition'), ('pvBooked', 'pv_discount_booked'), ('inventory', 'inventory'), ('relatedParty', 'related_party')]
N = [('taxValue', 'tax_value'), ('properValue', 'proper_value')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}

def ymd(s):
    if not isinstance(s, str): return None
    m = re.fullmatch(r'(\d{4})-(\d{2})-(\d{2})', s.strip())
    if not m: return None
    try: return datetime.date(int(m[1]), int(m[2]), int(m[3]))
    except ValueError: return None
def num(d): return int(d.strftime('%Y%m%d'))

def ref_date(c, it):
    lv = c.get('law_version') or {}
    if it.get('surtax') is True and ymd(it.get('disposal_date')): return ymd(it['disposal_date'])
    mark = None
    dec, law = ymd(lv.get('decree_before_date')), ymd(lv.get('law_before_date'))
    if dec: mark = dec - datetime.timedelta(days=1)
    elif law and law < datetime.date(1999, 1, 1): mark = law - datetime.timedelta(days=1)
    ev = ymd(it.get('event_date'))
    if mark and ev: return ev if ev <= mark else mark
    return ev or mark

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
            if it.get('kind') != 'cost': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif all(it.get(k) is None for k in ('method', 'tax_basis', 'item', 'allocation', 'tax_value')): why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = []
            d = ref_date(c, it)
            if d: f.append(f'date := some {num(d)}')
            for k, s, table in ENUM:
                if it.get(s) in table: f.append(f'{k} := some {table[it[s]]}')
            for k, s in [('acqDate', 'event_date'), ('valuedAt', 'valued_at')]:
                if ymd(it.get(s)): f.append(f'{k} := some {num(ymd(it[s]))}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {it[s]}' for k, s in N if isinstance(it.get(s), int) and not isinstance(it.get(s), bool) and it[s] >= 0]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
