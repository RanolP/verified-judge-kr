"""증여추정(상증세법 제44조·제45조) 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/gift44/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 transfer44/fund45가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다. 같은 사건번호는 처음 것만.
- basis가 없으면 kind로 채운다(transfer44 → spouse_transfer, fund45 → acquisition_fund). kind와 basis가 어긋나면 kind를 따른다.
- 기준일: event_date(증여 추정일). 없으면 판결의 '법률 제N호로 개정되기 전의 것' 표기에서 그 개정 시행 전날, 그것도 없으면 선고일.
- kind별로 그 조문의 필드만 옮긴다.
"""
import json, sys, re
# 상속세 및 증여세법 개정 공포번호 → 그 개정이 시행되기 전날(종전 조문이 적용되는 마지막 날). docs/gift44/versions.md
BEFORE = {5193: 19961231, 5582: 19981231, 6048: 19991231, 6301: 20001231, 6780: 20021231, 7010: 20031231, 8828: 20071231,
          9269: 20081231, 9916: 20091231, 11130: 20111231, 11609: 20121231, 11845: 20130828, 13557: 20151231, 21219: 20251231}
GR = {'spouse_transfer': '.spouseTransfer', 'via_related': '.viaRelated', 'acquisition_fund': '.acquisitionFund', 'debt_repayment': '.debtRepayment'}
G44, G45 = ('spouse_transfer', 'via_related'), ('acquisition_fund', 'debt_repayment')
DM = {'auction': '.auction', 'bankruptcy': '.bankruptcy', 'public_sale': '.publicSale', 'exchange_market': '.exchangeMarket',
      'kosdaq_market': '.kosdaqMarket', 'ats': '.ats', 'off_hours': '.offHours', 'ordinary': '.ordinary'}
B44 = [('spouseOrLineal', 'transferee_is_spouse_or_lineal'), ('intermediaryRelated', 'intermediary_related'),
       ('registeredExchange', 'registered_exchange'), ('considerationProven', 'consideration_proven'), ('transferVoid', 'transfer_void')]
N44 = [('incomeTaxSum', 'income_tax_sum'), ('presumedGiftTax', 'presumed_gift_tax')]
B45 = [('sourceExplained', 'source_explained'), ('ownMeans', 'own_means'), ('donorWealth', 'donor_wealth')]
N45 = [('fundAmount', 'fund_amount'), ('provenAmount', 'proven_amount'), ('tenYearTotal', 'ten_year_total')]
EXP = ('lawful', 'unlawful', 'undetermined')

def ymd(s):
    m = re.fullmatch(r'(\d{4})-(\d{2})-(\d{2})', s.strip()) if isinstance(s, str) else None
    return int(m.group(1) + m.group(2) + m.group(3)) if m else None

def nat(v):
    if isinstance(v, bool): return None
    if isinstance(v, (int, float)) and v >= 0: return int(v)
    if isinstance(v, str) and re.fullmatch(r'[\d,]+', v.strip()): return int(v.replace(',', ''))
    return None

rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        lv = c.get('law_version') or {}
        no = nat(lv.get('law_promulgation_no'))
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            kind = it.get('kind')
            why = None
            if kind not in ('transfer44', 'fund45'): why = 'kind ' + str(kind)
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            allowed = G44 if kind == 'transfer44' else G45
            basis = it.get('basis') if it.get('basis') in allowed else allowed[0]
            date = ymd(it.get('event_date')) or BEFORE.get(no) or ymd(c['date'])
            f = [f'date := {date}', f'ground := some {GR[basis]}']
            if kind == 'transfer44':
                a = ymd(it.get('assessment_date'))
                if a: f.append(f'assessDate := some {a}')
                d = ymd(it.get('first_transfer_date'))
                if d: f.append(f'firstTransferDate := some {d}')
                if it.get('disposal_mode') in DM: f.append(f"disposal := some {DM[it['disposal_mode']]}")
                bs, ns = B44, N44
            else:
                bs, ns = B45, N45
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in bs if isinstance(it.get(s), bool)]
            f += [f'{k} := some {nat(it.get(s))}' for k, s in ns if nat(it.get(s)) is not None]
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), it['holding'], note]))
print('\n'.join(rows))
