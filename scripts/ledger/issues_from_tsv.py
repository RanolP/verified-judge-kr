"""옛 구조의 TSV에서 영역의 쟁점 목록과 옛 수치를 기계적으로 만든다.

사용: python3 scripts/ledger/issues_from_tsv.py <영역>
입력: scripts/<영역>/<세트>.tsv (열: id, date, facts, expect, note), <세트>_fail.txt, <세트>_literal_fail.txt
출력: docs/<영역>/issues.json      (prepare.py의 입력. old_facts는 옛 구조의 입력값으로, 참고일 뿐 전제가 아니다)
      docs/<영역>/old_results.json (세트별 쟁점 수와 옛 calibrated·literal 재현 수)
"""
import re, sys
from common import *

SKIP = {'law_dates'}


def fail_ids(p):
    if not p.exists():
        return None
    return [l.split()[0] for l in p.read_text(encoding='utf-8').splitlines() if l.strip() and not l.startswith('#')]


def main():
    area = sys.argv[1]
    areas = load_json(ROOT / 'docs' / 'ledger_areas.json')['areas']
    d = ROOT / areas[area]['legacy_scripts']
    issues, old = [], {}
    for tsv in sorted(areas[area]['tsv']):
        st = tsv[:-4]
        if st in SKIP:
            continue
        n = 0
        for line in (d / tsv).read_text(encoding='utf-8').splitlines():
            if not line.strip() or line.startswith('#'):
                continue
            c = line.split('\t')
            m = re.match(r'^\d+[가-힣]+\d+', c[0])
            issues.append({'id': c[0], 'case': m.group(0) if m else c[0], 'set': st, 'old_expect': c[3],
                           'old_facts': c[2], 'old_note': c[4] if len(c) > 4 else ''})
            n += 1
        cf, lf = fail_ids(d / f'{st}_fail.txt'), fail_ids(d / f'{st}_literal_fail.txt')
        old[st] = {'issues': n, 'calibrated': None if cf is None else n - len(cf),
                   'literal': None if lf is None else n - len(lf)}
    dump_json(ROOT / 'docs' / area / 'issues.json', issues)
    dump_json(ROOT / 'docs' / area / 'old_results.json', old)
    print(area, len(issues), old)


if __name__ == '__main__':
    main()
