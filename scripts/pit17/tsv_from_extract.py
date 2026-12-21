"""배당소득·의제배당 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/pit17/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점·경고는 stderr)
- kind가 dividend가 아니거나, holding이 lawful/unlawful/undetermined가 아니거나, event가 null·other이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일(facts의 date): event_date(YYYY → YYYY1231, YYYY-MM → YYYYMM01).
  없으면 law_version의 '법률 제N호로 개정되기 전의 것'에서 그 법률 시행일의 전날(scripts/pit17/law_dates.tsv).
  그것도 없으면 선고일(stderr에 경고). event_date가 그 법률 시행일 이후이면 stderr에 경고만 한다.
"""
import json, sys, re, os, datetime
EV = {'profit': '.profit', 'reduction': '.reduction', 'capitalization': '.capitalization', 'treasury_allot': '.treasuryAllot',
      'liquidation': '.liquidation', 'merger': '.merger', 'division': '.division'}
SRC = {'earned': '.earned', 'capital_reserve': '.capitalReserve', 'treasury_cancel_gain': '.treasuryCancelGain', 'reorg_gain': '.reorgGain',
       'revaluation_other': '.revalOther', 'revaluation_land': '.revalLand', 'revaluation_mixed': '.revalMixed',
       'revaluation_unspecified': '.revalUnspec', 'other': '.other'}
VAL = {'par': '.par', 'market': '.market', 'old_cost': '.oldCost', 'other': '.other'}
B = [('holder', 'recipient_is_equity_holder'), ('formal', 'formal_distribution'), ('attributed', 'attributed'), ('formSale', 'form_sale'),
     ('cancelled', 'issuer_cancelled'), ('cancelPurpose', 'cancel_purpose'), ('gain', 'gain_found'), ('reserveExcl', 'reserve_exclusion_met'),
     ('revalCorp', 'reval_eligible_corp'), ('treasuryHeld', 'treasury_held'), ('excess', 'excess_allotted'), ('qualified', 'qualified_reorg'),
     ('marketAbovePar', 'market_above_par'), ('bonusUntaxed', 'bonus_untaxed_at_receipt'), ('bonusParInCost', 'bonus_par_in_cost'),
     ('orgChange', 'org_change')]
N = [('received', 'received_amount'), ('cost', 'acquisition_cost'), ('allotted', 'allotted_shares'), ('proRata', 'pro_rata_shares')]
EXP = {'lawful', 'unlawful', 'undetermined'}

LAW = {}
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'law_dates.tsv'), encoding='utf-8') as fh:
    next(fh)
    for ln in fh:
        p = ln.rstrip('\n').split('\t')
        if len(p) >= 4 and p[1].strip().isdigit() and re.fullmatch(r'\d{8}', p[3].strip().replace('-', '').replace('.', '')):
            LAW[(p[0], int(p[1]))] = p[3].strip().replace('-', '').replace('.', '')

def norm(d):
    """'YYYY-MM-DD' | 'YYYY-MM' | 'YYYY' → YYYYMMDD 문자열."""
    d = d.strip()
    if re.fullmatch(r'\d{4}-\d{2}-\d{2}', d): return d.replace('-', '')
    if re.fullmatch(r'\d{4}-\d{2}', d): return d.replace('-', '') + '01'
    if re.fullmatch(r'\d{4}', d): return d + '1231'
    return None

def law_effective(c):
    lv = c.get('law_version') or {}
    name, no = lv.get('law_name'), lv.get('law_promulgation_no')
    if not name or no is None or not str(no).strip().isdigit(): return None
    return LAW.get((name, int(str(no).strip())))

def day_before(ymd):
    d = datetime.date(int(ymd[:4]), int(ymd[4:6]), int(ymd[6:])) - datetime.timedelta(days=1)
    return d.strftime('%Y%m%d')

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
            if it.get('kind') != 'dividend': why = 'kind other'
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif it.get('event') not in EV: why = 'event ' + str(it.get('event'))
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            eff = law_effective(c)
            date = norm(it['event_date']) if it.get('event_date') else None
            if date and eff and date >= eff:
                print('#WARN', iid, f'event_date {date}가 판례가 적은 개정 법률 시행일 {eff} 이후', sep='\t', file=sys.stderr)
            if not date:
                if eff: date = day_before(eff)
                else:
                    date = c['date'].replace('-', '')
                    print('#WARN', iid, '사유 발생일·구 법 표기 없음: 선고일을 기준일로 씀', sep='\t', file=sys.stderr)
            f = [f'date := {date}', f"event := some {EV[it['event']]}"]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {it[s]}' for k, s in N if isinstance(it.get(s), int) and not isinstance(it.get(s), bool) and it[s] >= 0]
            if it.get('source') in SRC: f.append(f"source := some {SRC[it['source']]}")
            if it.get('stock_valuation') in VAL: f.append(f"stockValuation := some {VAL[it['stock_valuation']]}")
            if it.get('bonus_source') in SRC: f.append(f"bonusSource := some {SRC[it['bonus_source']]}")
            if it.get('bonus_date') and norm(it['bonus_date']): f.append(f"bonusDate := some {norm(it['bonus_date'])}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), it['holding'], note]))
print('\n'.join(rows))
