"""공익법인 출연재산 과세가액 불산입·사후관리 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증·hold-out 모두 같은 변환.
사용: python3 scripts/gift48/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)
- kind가 과세 근거 여덟 가지가 아니거나 holding이 lawful/unlawful/undetermined가 아니면 건너뛴다. 같은 사건번호는 처음 것만.
- 기준일: event_date, 없으면 선고일. inheritance는 event_date(상속개시일)를 deathDate로도 옮긴다.
- 지분율(stake_percent)은 만분율 정수로 옮긴다(소수 셋째 자리부터 버림). 금액·주식 수는 음이 아닌 정수만 옮긴다.
"""
import json, sys, re
from decimal import Decimal, InvalidOperation
G = {'inheritance': '.inheritance', 'gift': '.gift', 'stock': '.stock', 'not_used': '.notUsed', 'income': '.income',
     'sale': '.sale', 'self_dealing': '.selfDealing', 'director': '.director'}
B = [('publicEntity', 'public_entity'), ('performed', 'performed'), ('decedentPledge', 'decedent_pledge'), ('abroad', 'abroad'),
     ('delayLegal', 'delay_legal'), ('inDeadline', 'within_filing_deadline'), ('reverted', 'reverted_to_heir'),
     ('faithful', 'faithful'), ('conglomerate', 'conglomerate'), ('noVoteCharity', 'no_vote_charity'), ('issuerRelated', 'issuer_related'),
     ('ministerApproved', 'minister_approved'), ('byStatute', 'by_statute'),
     ('used', 'used'), ('usedOutside', 'used_outside'), ('usedInTime', 'used_in_time'), ('obstacle', 'obstacle'),
     ('obstacleKnown', 'obstacle_known'), ('knownExcused', 'obstacle_overcome_other_cause'), ('recognized', 'minister_recognized'),
     ('reported', 'reported'), ('impossible', 'use_impossible'), ('notAttributable', 'not_attributable'),
     ('shortTotal', 'short_on_total'), ('shortContrib', 'short_on_contributed'),
     ('relatedUser', 'related_user'), ('fairPrice', 'fair_price'), ('relatedEmployee', 'related_employee')]
D = [('pledgeDate', 'pledge_date'), ('performDate', 'perform_date'), ('delayEnd', 'delay_end_date'), ('receivedDate', 'received_date'),
     ('useDate', 'use_date'), ('obstacleEnd', 'obstacle_end_date')]
N = [('sharesSum', 'shares_sum'), ('sharesTotal', 'shares_total'), ('incomeContrib', 'income_contributed'), ('incomeOther', 'income_unrelated'),
     ('incomeTax', 'income_tax'), ('incomeUsed', 'income_used'), ('proceeds', 'sale_proceeds'), ('used1', 'used_within_1y'),
     ('used2', 'used_within_2y'), ('used3', 'used_within_3y'), ('relatedDirectors', 'related_directors'), ('directors', 'directors')]
EXP = {'lawful': 'lawful', 'unlawful': 'unlawful', 'undetermined': 'undetermined'}
def ymd(s):
    return s.replace('-', '') if isinstance(s, str) and re.fullmatch(r'\d{4}-\d{2}-\d{2}', s) else None
def nat(x):
    if isinstance(x, bool): return None
    if isinstance(x, int) and x >= 0: return x
    if isinstance(x, float) and x >= 0 and x == int(x): return int(x)
    if isinstance(x, str) and re.fullmatch(r'[\d,]+', x.strip()): return int(x.replace(',', ''))
    return None
def bp(x):
    if isinstance(x, bool) or x is None: return None
    try: v = Decimal(str(x).replace('%', '').strip())
    except InvalidOperation: return None
    return int(v * 100) if v >= 0 else None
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
            if it.get('kind') not in G: why = 'kind ' + str(it.get('kind'))
            elif it.get('holding') not in EXP: why = 'holding ' + str(it.get('holding'))
            if why:
                print('#SKIP', iid, why, (it.get('summary') or '')[:60], sep='\t', file=sys.stderr); continue
            ev = ymd(it.get('event_date'))
            f = [f"ground := {G[it['kind']]}", f"date := {ev or c['date'].replace('-', '')}"]
            if it['kind'] == 'inheritance' and ev: f.append(f'deathDate := some {ev}')
            f += [f'{k} := some {ymd(it[s])}' for k, s in D if ymd(it.get(s))]
            f += [f'{k} := some {str(it[s]).lower()}' for k, s in B if isinstance(it.get(s), bool)]
            f += [f'{k} := some {nat(it[s])}' for k, s in N if nat(it.get(s)) is not None]
            if bp(it.get('stake_percent')) is not None: f.append(f"stakeBp := some {bp(it['stake_percent'])}")
            note = (it.get('holding_note') or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), EXP[it['holding']], note]))
print('\n'.join(rows))
