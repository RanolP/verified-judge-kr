"""영역의 대장을 집계한다.

사용: python3 scripts/ledger/summary.py <영역> [--write]
  --write: docs/<영역>/ledger_summary.json, <lean_dir>/Cases.lean(모든 판례 파일 import)을 쓴다.

집계 항목(세트별: 보정용 / 검증용 / hold-out):
  proved          증명됨(holding theorem이 있고 빌드가 통과)
  proved_pure     그중 판단 전제 없이 인정사실과 규칙만으로 증명
  with_assess     그중 법원의 판단을 전제로 받은 쟁점 수
  assessments     받은 판단 전제의 개수(증명된 쟁점 기준)
  same_case       그중 같은 판결이 세운 법리로 증명한 쟁점 수
  proved_weak     그중 결론보다 약한 목표인 쟁점 수(rules.json의 weak_goals. 요건 일부만 증명했거나, 막는 사유가 없다는 것까지는 증명하지 않음)
  strong          그중 약점이 하나도 없는 쟁점 수(strength.py의 등급)
  weak:<약점>     약점별 쟁점 수(겹칠 수 있다)
  unproved        미증명(종류별)
"""
import sys
from collections import Counter
from common import *
from strength import used_table, weaknesses


def summarize(area):
    """영역의 (집계, rules.json, 옮긴 판결의 모듈 이름)."""
    rules = load_json(ROOT / 'docs' / area / 'rules.json')
    stats, mods, pending = {}, [], []
    used = used_table(ROOT, area)
    for lp in sorted((ROOT / 'docs' / area / 'ledger').glob('*.json')):
        led = load_json(lp)
        if any(s.get('class') is None for s in led['sentences']):
            pending.append(led['case'])
            continue
        mods.append(led['module'])
        for it in led['issues']:
            s = stats.setdefault(it['set'], Counter())
            s['issues'] += 1
            s['sentences_used'] += len(it.get('findings', [])) + len(it.get('assessments', []))
            s['lower_court_premises'] += sum(1 for k in ('findings', 'assessments') for p in it.get(k, [])
                                             if p['src'][:1] in ('a', 'b'))
            if it['status'] == 'proved':
                s['proved'] += 1
                n = len(it.get('assessments', []))
                s['assessments'] += n
                s['with_assess' if n else 'proved_pure'] += 1
                if it.get('goal') in rules.get('weak_goals', []):
                    s['proved_weak'] += 1
                weak = weaknesses(led['case'], it, rules, used.get(it['id']))
                s['strong'] += not weak
                for k in weak:
                    s['weak:' + k] += 1
                if it.get('same_case_doctrine'):  # proved only
                    s['same_case'] += 1
            else:
                s['unproved'] += 1
                s['unproved:' + it['unproved_kind']] += 1
                if it.get('partial'):
                    s['partial'] += 1
    out = {'area': area, 'pending_cases': pending, 'sets': {k: dict(v) for k, v in stats.items()}}
    return out, rules, mods


def main():
    area = sys.argv[1]
    out, rules, mods = summarize(area)
    print(json.dumps(out, ensure_ascii=False, indent=1))
    if '--write' in sys.argv:
        dump_json(ROOT / 'docs' / area / 'ledger_summary.json', out)
        mod = rules['rules_module'].rsplit('.', 1)[0]
        (ROOT / rules['lean_dir'] / 'Cases.lean').write_text(
            ''.join(f'import {mod}.Cases.{m}\n' for m in sorted(mods)), encoding='utf-8')


if __name__ == '__main__':
    main()
