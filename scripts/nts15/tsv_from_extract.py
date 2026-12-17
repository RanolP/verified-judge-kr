"""신의칙·비과세관행·소급과세 추출 JSON → TSV(id, date, facts, expect, note). 보정·검증 모두 같은 변환을 쓴다.
사용: python3 scripts/nts15/tsv_from_extract.py <extract.json> [...] > out.tsv  (건너뛴 쟁점은 stderr)

변환 원칙:
- 요건 필드(true/false)를 그대로 옮기고 null은 생략한다(모형에서 none).
- holding이 other이거나 doctrine이 other인 쟁점은 건너뛴다.
- holding_reason이 other이고 요건 필드가 전부 null인 쟁점(요건별 판단이 없는 쟁점)은 건너뛴다.
- holding_reason이 가리키는 요건이 null이면 그 요건에 법원 판단을 넣는다(no_public_statement→publicStatement false,
  fault→noFault false, no_reliance→reliance false, facts_changed→factsChanged true, no_practice→longNonTaxation false,
  no_intent→intentNotToTax false, not_retroactive→retroactiveApplied false). holding_reason은 법원이 어느 요건을 부정했는지를 적은 것이다.
- 파기환송인데 결론을 가르는 요건이 미정(납세자 신의칙에서 betrayal null)이면 기대값을 undetermined로 한다.
"""
import json, sys
DOC = {'good_faith_authority': '.authority', 'good_faith_taxpayer': '.taxpayer',
       'non_taxation_practice': '.practice', 'retroactivity': '.retroactivity'}
FIELDS = [('publicStatement', 'public_statement'), ('competent', 'statement_by_competent'), ('noFault', 'taxpayer_no_fault'),
          ('reliance', 'reliance_act'), ('contrary', 'contrary_disposition'), ('harmed', 'interest_harmed'),
          ('factsChanged', 'facts_changed'), ('longNonTaxation', 'long_non_taxation'), ('intentNotToTax', 'intent_not_to_tax'),
          ('betrayal', 'taxpayer_betrayal'), ('liabilityBefore', 'liability_established_before'),
          ('retroactiveApplied', 'retroactive_application')]
rows = []
for path in sys.argv[1:]:
    for c in json.load(open(path)):
        for it in c['issues']:
            iid = f"{c['case'].split(',')[0].strip()}-{it['id']}"
            why = None
            if it['holding'] not in ('violated', 'not_violated'): why = 'holding ' + it['holding']
            elif it['doctrine'] not in DOC: why = 'doctrine other'
            vals = [(k, it.get(src)) for k, src in FIELDS]
            R = {'no_public_statement': ('publicStatement', False), 'fault': ('noFault', False), 'no_reliance': ('reliance', False),
                 'facts_changed': ('factsChanged', True), 'no_practice': ('longNonTaxation', False),
                 'no_intent': ('intentNotToTax', False), 'not_retroactive': ('retroactiveApplied', False)}
            if it['holding_reason'] in R:
                k0, v0 = R[it['holding_reason']]
                vals = [(k, v0 if k == k0 and v is None else v) for k, v in vals]
            if not why and it['holding_reason'] == 'other' and all(v is None for _, v in vals): why = '요건별 판단 없음'
            if why:
                print('#SKIP', iid, why, (it['summary'] or '')[:60], sep='\t', file=sys.stderr); continue
            f = [f"doctrine := {DOC[it['doctrine']]}"] + [f'{k} := some {str(v).lower()}' for k, v in vals if v is not None]
            exp = 'violated' if it['holding'] == 'violated' else 'notViolated'
            if it['doctrine'] == 'good_faith_taxpayer' and it.get('taxpayer_betrayal') is None and c['outcome'] == '파기환송':
                exp = 'undetermined'
            note = (it['holding_note'] or '').replace('\t', ' ').replace('\n', ' ')[:200]
            rows.append('\t'.join([iid, c['date'].replace('-', ''), ', '.join(f), exp, note]))
print('\n'.join(rows))
