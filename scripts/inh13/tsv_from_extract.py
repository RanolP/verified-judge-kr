"""상속세 과세가액(상증법 제13~15조) 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/inh13/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 gift_addition/presumed/deduction이 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다. 같은 사건번호는 처음 것만.
- 상속개시일 구간: event_date가 있으면 deathLo = deathHi = 그 날.
  없으면 deathHi = 선고일. law_version.law_promulgation_no가 아래 표에 있으면 deathHi = (그 개정법 시행일 전날)과 선고일 중 이른 날.
  law_explicit에 '증여세법'이 있으면 deathLo = 19970101(상속세및증여세법 시행일), '상속세법('이면(구 상속세법) deathHi는 19961231 이하.
"""
import json, sys, re
KIND = {'gift_addition': '.giftAdd', 'presumed': '.presumed', 'deduction': '.deduction'}
ITEM = {'public_charge': '.publicCharge', 'funeral': '.funeral', 'debt': '.debt', 'guaranty': '.guaranty', 'gift_debt': '.giftDebt'}
SEC = {'lien': '.lien', 'pledge': '.pledge', 'mortgage': '.mortgage', 'jeonse': '.jeonse', 'lease': '.lease',
       'transfer_security': '.transferSecurity', 'movable_security': '.movableSecurity', 'attachment': '.attachment', 'unsecured': '.unsecured'}
# 상속세및증여세법 개정법률 공포번호 → 시행일 전날 ("… 개정되기 전의 것"이면 상속개시일은 그 전)
BEFORE = {'5193': 19961231, '5582': 19981231, '6048': 19991231, '6301': 20001231, '6780': 20021231, '7010': 20031231,
          '7335': 20050113, '7580': 20050712, '8139': 20061231, '8828': 20071231, '9269': 20081231, '9916': 20091231,
          '10411': 20101231, '11130': 20111231, '11609': 20121231, '12168': 20131231, '12844': 20141118, '13557': 20151231,
          '14388': 20161231, '15224': 20171231, '16102': 20181231, '16846': 20191231, '17654': 20201231, '18591': 20211231,
          '19195': 20221231, '19932': 20231231, '21219': 20251231}
B = [('resident', 'resident'), ('doneeHeir', 'donee_is_heir'), ('giftProven', 'gift_proven'), ('withinPeriod', 'within_period'),
     ('domestic', 'domestic_asset'), ('excluded', 'excluded_gift'), ('deficit', 'deductions_exceed_estate'), ('floored', 'excess_ignored'),
     ('thresholdMet', 'threshold_met'), ('usageClear', 'usage_clear'), ('officeDeducted', 'office_deducted'), ('proven', 'debt_proven'),
     ('namedBorrower', 'named_borrower'), ('sham', 'sham'), ('principalInsolvent', 'principal_insolvent'), ('laterFixed', 'later_fixed'),
     ('refusal', 'refusal_of_claim'), ('businessBooks', 'business_books'), ('relatesAsset', 'relates_to_asset')]
N = [('amt1y', 'amount_1y'), ('back1y', 'redeposit_1y'), ('amt2y', 'amount_2y'), ('back2y', 'redeposit_2y'), ('unexplained', 'unexplained_amount'),
     ('included', 'included_amount'), ('funeralSpent', 'funeral_spent'), ('shrineSpent', 'shrine_spent'), ('funeralAllowed', 'funeral_allowed')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}

def ymd(s):
    m = re.fullmatch(r'(\d{4})-(\d{2})-(\d{2})', s or '')
    return int(m.group(1) + m.group(2) + m.group(3)) if m else None

rows, seen = [], set()
for path in sys.argv[1:]:
    for c in json.load(open(path, encoding='utf-8')):
        case = re.split(r'[,\s]', c['case'].strip())[0]
        if case in seen:
            print('#SKIP', case, '중복 판결', sep='\t', file=sys.stderr); continue
        seen.add(case)
        lv = c.get('law_version') or {}
        expl = (lv.get('law_explicit') or '').replace(' ', '')
        no = re.sub(r'\D', '', str(lv.get('law_promulgation_no') or '')).lstrip('0')
        decided = ymd(c['date'])
        for it in c['issues']:
            iid = f"{case}-{it['id']}"
            why = None
            if it.get('kind') not in KIND: why = 'kind ' + str(it.get('kind'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f"kind := {KIND[it['kind']]}"]
            d = ymd(it.get('event_date'))
            if d:
                f += [f'deathLo := {d}', f'deathHi := {d}']
            else:
                lo, hi = 0, decided
                if '증여세법' in expl: lo = 19970101
                elif '상속세법(' in expl: hi = min(hi, 19961231)
                if no in BEFORE and ('증여세법' in expl or no == '5193'): hi = min(hi, BEFORE[no])
                if lo: f.append(f'deathLo := {lo}')
                f.append(f'deathHi := {hi}')
            g = ymd(it.get('gift_date'))
            if g: f.append(f'giftDate := some {g}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {it[s]}' for k, s in N if isinstance(it.get(s), int) and not isinstance(it.get(s), bool) and it[s] >= 0]
            if it.get('item') in ITEM: f.append(f"item := some {ITEM[it['item']]}")
            if it.get('security') in SEC: f.append(f"security := some {SEC[it['security']]}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
