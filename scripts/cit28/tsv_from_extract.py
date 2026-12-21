"""지급이자 손금불산입(업무무관 자산·가지급금) 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/cit28/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 loan/realty/share/leverage_realty/borrowing이 아니거나(expense, other) holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- disallowed_items가 있는데 interest도 asset_cost도 없으면(대손금·인정이자만 다툰 쟁점) 건너뛴다.
- kind별 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date(문제된 사업연도 종료일), 없으면 판결의 '구 법' 표기 공포번호가 가리키는 개정법 시행 전날, 그것도 없으면 선고일.
"""
import json, sys, re
# 법인세법 개정법률 공포번호 → 그 개정법 시행 전날(= '개정되기 전의 것'이 적용되는 마지막 날)
LAW_END = {'3794': '19851231', '4282': '19901231', '4664': '19931231', '4804': '19941231', '5033': '19951231', '5581': '19981231',
           '6558': '20011231', '7317': '20041231', '8141': '20061231', '9267': '20081231', '9673': '20090520',
           '10423': '20101231', '11128': '20111231', '11607': '20121231', '12166': '20131231', '12850': '20141231',
           '13555': '20151231', '14386': '20161231', '15222': '20171231', '16008': '20181231'}
KIND = {'loan': '.loan', 'realty': '.realty', 'share': '.share', 'leverage_realty': '.leverageRealty', 'borrowing': '.borrowing'}
ENUM = {'transaction': ('transaction', {'lending': '.lending', 'quasi_loan': '.quasiLoan', 'delayed_collection': '.delayedCollection',
                                        'collateral': '.collateral', 'payment': '.payment'}),
        'ground': ('ground', {'unused': '.unused', 'trading': '.trading', 'listed_type': '.listedType'}),
        'grace_class': ('graceClass', {'special_site': '.specialSite', 'contractor_site': '.contractorSite', 'building_site': '.buildingSite',
                                       'trading': '.trading', 'bare_land': '.bareLand', 'other': '.other'}),
        'restriction_kind': ('restriction', {'statute': '.statute', 'administrative': '.administrative', 'none': '.notRestricted'})}
BOOL = [('relatedParty', 'related_party'), ('businessRelated', 'business_related'), ('interestCharged', 'interest_charged'),
        ('delayJustified', 'delay_justified'), ('validCause', 'valid_cause'), ('acquisitionValid', 'acquisition_valid'),
        ('directlyUsed', 'directly_used'), ('typeException', 'type_exception_met'), ('mainBusiness', 'main_business_realty'),
        ('restrictBlocks', 'restriction_blocks_intended_use'), ('listedExclusion', 'listed_exclusion'), ('justified', 'justified_reason'),
        ('ownName', 'own_name'), ('beneficial', 'beneficial_holder'), ('excludedShare', 'excluded_share'),
        ('bookValuePositive', 'book_value_positive'), ('excessBorrowing', 'excess_borrowing'), ('listedUse', 'listed_use'),
        ('useException', 'use_exception_met'), ('freeUse', 'free_use'), ('financialInstitution', 'financial_institution'),
        ('fromPublic', 'raised_from_public')]
DATE = [('acquireDate', 'acquire_date'), ('useStartDate', 'use_start_date'), ('disposedDate', 'disposed_date'),
        ('restrictStart', 'restriction_start'), ('restrictEnd', 'restriction_end')]
NAT = [('graceMonths', 'grace_months'), ('realtySales3y', 'realty_sales_3y'), ('totalRevenue3y', 'total_revenue_3y'),
       ('borrowings', 'borrowings'), ('equity', 'equity')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
isdate = lambda s: isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s)
rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            f = []
            f += [f'{k} := some {m[it[s]]}' for s, (k, m) in ENUM.items() if it.get(s) in m]
            if isinstance(it.get('nonprofit_purpose_business'), bool): f.append(f"nonprofitPurpose := some {str(it['nonprofit_purpose_business']).lower()}")
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in BOOL if isinstance(it.get(s), bool)]
            f += [f"{k} := some {it[s].replace('-', '')}" for k, s in DATE if isdate(it.get(s))]
            f += [f'{k} := some {it[s]}' for k, s in NAT if isinstance(it.get(s), int) and not isinstance(it.get(s), bool) and it[s] >= 0]
            items = it.get('disallowed_items') or []
            why = None
            if it.get('kind') not in KIND: why = 'kind ' + str(it.get('kind'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif items and not ({'interest', 'asset_cost'} & set(items)): why = '지급이자·자산비용 손금불산입 아님: ' + ','.join(items)
            elif not f: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            no = re.sub(r'\D', '', str((c.get('law_version') or {}).get('law_promulgation_no') or ''))
            if isdate(it.get('event_date')): date = it['event_date'].replace('-', '')
            elif no in LAW_END: date = LAW_END[no]
            else: date = c['date'].replace('-', '')
            f = [f'date := {date}', f"kind := some {KIND[it['kind']]}"] + f
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
