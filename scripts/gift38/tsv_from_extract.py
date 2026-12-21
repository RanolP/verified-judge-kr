"""자본거래 등에 따른 이익의 증여 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/gift38/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 other이거나 모르는 값이면, holding이 lawful/unlawful/undetermined가 아니면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일(Lean `date`): event_date(증여일). 판결문에 날짜가 없으면 "…호로 개정되기 전의 것" 표기
  (쟁점의 applied_law_no, 없으면 판결의 law_promulgation_no)의 개정 시행 전날. event_date가 그 시행일 이후이면
  표기와 어긋나므로 역시 시행 전날로 맞춘다(구 법 표기 우선). 둘 다 없으면 건너뛴다. 선고일은 쓰지 않는다.
- 비율(%)은 만분율로 바꾼다(반올림).
"""
import json, sys, re, datetime
# 상속세 및 증여세법 개정 법률 공포번호 → 시행일 (data/statutes/상속세및증여세법/법률/*/index.tsv, docs/gift38/versions.md)
EFFECTIVE = {'5193': '1997-01-01', '5582': '1999-01-01', '6048': '2000-01-01', '6301': '2001-01-01', '6780': '2003-01-01',
             '7010': '2004-01-01', '7335': '2005-01-14', '7580': '2005-07-13', '8139': '2007-01-01', '8828': '2008-01-01',
             '9269': '2009-01-01', '9916': '2010-01-01', '10411': '2011-01-01', '11130': '2012-01-01', '11609': '2013-01-01',
             '12168': '2014-01-01', '12844': '2014-11-19', '13557': '2016-01-01', '14388': '2017-01-01', '15224': '2018-01-01',
             '16102': '2019-01-01', '16846': '2020-01-01', '17654': '2021-01-01', '18591': '2022-01-01', '19195': '2023-01-01',
             '19932': '2024-01-01', '20777': '2025-03-14', '21219': '2026-01-01'}
KIND = {'merger': '.merger', 'capital_increase': '.capIncrease', 'capital_reduction': '.capReduction', 'in_kind': '.inKind',
        'convertible': '.convertible', 'specific_corp': '.specificCorp', 'listing': '.listing', 'merger_listing': '.mergerListing',
        'use_service': '.useService', 'reorg': '.reorg', 'value_rise': '.valueRise', 'related_sales': '.relatedSales',
        'transfer35': '.transfer35'}
SUB = {'low_reallot': '.lowReallot', 'low_no_reallot': '.lowNoReallot', 'low_direct': '.lowDirect', 'high_reallot': '.highReallot',
       'high_no_reallot': '.highNoReallot', 'high_direct': '.highDirect', 'similar': '.similar', 'low': '.low', 'high': '.high',
       'free': '.free'}
SIGN = {'negative': '.neg', 'zero': '.zero', 'positive': '.pos'}
METHOD = {'statutory': '.statutory', 'transaction_share': '.transactionShare', 'other_provision': '.otherProvision'}
BASIS = {'before_event': '.beforeEvent', 'after_event': '.afterEvent'}
DEEMED = {'yes': '.yes', 'no': '.no', 'unresolved': '.unresolved'}
CORP = {'loss': '.loss', 'dormant': '.dormant', 'controlled': '.controlled', 'none': '.notSpecific'}
ENUMS = [('sub', 'subtype', SUB), ('before', 'value_before_sign', SIGN), ('after', 'value_after_sign', SIGN),
         ('method', 'gain_method', METHOD), ('preBasis', 'pre_value_basis', BASIS), ('deemed', 'deemed_offering', DEEMED),
         ('corp', 'corp_type', CORP)]
BOOLS = [('txExists', 'transaction_exists'), ('shareExchange', 'share_exchange'), ('relation', 'special_relation'),
         ('justCause', 'just_cause'), ('avoidance', 'avoidance_purpose'), ('negPartTaxed', 'negative_part_taxed'),
         ('issuerListed', 'issuer_listed'), ('publicOffering', 'public_offering'), ('lossTwoYears', 'loss_two_years'),
         ('carryover', 'carryover_loss'), ('currentLoss', 'current_year_loss')]
DATES = [('dispDate', 'disposition_date'), ('acquire', 'acquire_date'), ('listing', 'listing_date')]
NATS = [('holderPar', 'holder_par'), ('gain', 'gain_amount')]
PCTS = [('holderBp', 'holder_pct'), ('ratioBp', 'gain_ratio_pct'), ('controlBp', 'control_ratio_pct')]
EXP = {'lawful', 'unlawful', 'undetermined'}


def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None


def base_date(c, it):
    """증여일, 없거나 구 법 표기와 어긋나면 그 개정 시행 전날. 정할 수 없으면 None."""
    no = it.get('applied_law_no') or (c.get('law_version') or {}).get('law_promulgation_no')
    cutoff = EFFECTIVE.get(str(no)) if no is not None else None
    ev = it.get('event_date') if ymd(it.get('event_date')) else None
    if ev and (cutoff is None or ev < cutoff):
        return ymd(ev)
    if cutoff:
        d = datetime.date.fromisoformat(cutoff) - datetime.timedelta(days=1)
        return d.strftime('%Y%m%d')
    return None


rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            why = None
            date = None
            if it.get('kind') not in KIND: why = 'kind ' + str(it.get('kind'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            else:
                date = base_date(c, it)
                if date is None: why = '기준일 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f'date := {date}', f"kind := {KIND[it['kind']]}"]
            f += [f'{k} := some {m[it[s]]}' for k, s, m in ENUMS if it.get(s) in m]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in BOOLS if isinstance(it.get(s), bool)]
            f += [f'{k} := some {ymd(it[s])}' for k, s in DATES if ymd(it.get(s))]
            f += [f'{k} := some {int(it[s])}' for k, s in NATS if isinstance(it.get(s), (int, float)) and not isinstance(it.get(s), bool) and it[s] >= 0]
            f += [f'{k} := some {round(it[s] * 100)}' for k, s in PCTS if isinstance(it.get(s), (int, float)) and not isinstance(it.get(s), bool) and it[s] >= 0]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), it['holding'], note]))
print('\n'.join(rows))
