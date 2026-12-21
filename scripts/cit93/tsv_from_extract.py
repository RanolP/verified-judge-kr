"""외국법인·비거주자 국내원천소득 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/cit93/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점·기준일 경고는 stderr)
- kind가 source가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다.
- 사실 필드가 전부 null이면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일(Facts.date): event_date(지급일·양도일) → 없으면 law_version.amended_before_date(판결이 적은
  '… 개정되기 전의 것'의 공포일) 전날 → 그것도 없으면 선고일(stderr에 #DATE 경고).
"""
import json, sys, re, datetime
CAT = {'interest': '.interest', 'dividend': '.dividend', 'real_estate': '.realEstate', 'lease': '.lease', 'business': '.business',
       'service': '.service', 'employment': '.employment', 'real_estate_gain': '.realEstateGain', 'royalty': '.royalty',
       'securities_gain': '.securitiesGain', 'other_income': '.other'}
ENUM = [('category', 'income_category', CAT),
        ('taxKind', 'tax_kind', {'corporate': '.corporate', 'income': '.income'}),
        ('royaltyKind', 'royalty_kind', {'patent': '.patent', 'copyright': '.copyright', 'knowhow': '.knowhow', 'equipment': '.equipment'}),
        ('otherKind', 'other_kind', {'penalty': '.penalty', 'benefit': '.benefit', 'misc': '.misc'}),
        ('assessed', 'assessed_on', {'entity': '.entity', 'members': '.members'})]
B = [('domesticPayer', 'domestic_payer'), ('domesticAsset', 'domestic_asset'), ('performedInKorea', 'performed_in_korea'),
     ('treatyDeemsDomestic', 'treaty_deems_domestic'), ('loanInterest', 'loan_interest'), ('usedInKorea', 'used_in_korea'),
     ('registeredInKorea', 'registered_in_korea'), ('secretKnowhow', 'secret_knowhow'), ('equipmentLease', 'equipment_lease'),
     ('treatyUseBased', 'treaty_use_based'), ('shareTransfer', 'share_transfer'), ('listed', 'listed'), ('byMerger', 'by_merger'),
     ('viaMarket', 'via_market'), ('exceedsLoss', 'exceeds_loss'), ('recipientBusiness', 'recipient_business_in_korea'),
     ('payerBusiness', 'payer_business_related'), ('treatyBars', 'treaty_bars'), ('conduit', 'conduit'),
     ('ownerTreatyBars', 'owner_treaty_bars'), ('distributes', 'distributes_profit'), ('entitySeparate', 'entity_separate'),
     ('vehicleTreatyLiable', 'vehicle_treaty_liable'), ('vehicleTreatyOwner', 'vehicle_treaty_owner'), ('investorsProven', 'investors_proven')]
N = [('realEstatePct', 'real_estate_pct'), ('ownershipPct', 'ownership_pct')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
ISO = re.compile(r'^\d{4}-\d{2}-\d{2}$')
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
            for k, s, m in ENUM:
                if it.get(s) in m: f.append(f'{k} := some {m[it[s]]}')
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {it[s]}' for k, s in N if isinstance(it.get(s), int) and not isinstance(it.get(s), bool)]
            why = None
            if it.get('kind') != 'source': why = 'kind ' + str(it.get('kind'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            elif not f: why = '사실 필드 없음'
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            ev = it.get('event_date')
            ab = (c.get('law_version') or {}).get('amended_before_date')
            if ev and ISO.match(ev): date = ev.replace('-', '')
            elif ab and ISO.match(ab):
                date = (datetime.date.fromisoformat(ab) - datetime.timedelta(days=1)).strftime('%Y%m%d')
            else:
                date = c['date'].replace('-', '')
                print('#DATE', iid, '기준일 없음: 선고일 사용', sep='\t', file=sys.stderr)
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join([f'date := {date}'] + f), EXP[it['holding']], note]))
print('\n'.join(rows))
