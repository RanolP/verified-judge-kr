"""영역의 쟁점 목록에서 판결별 작업 파일(문장 분리본)을 만든다.

사용: python3 scripts/ledger/prepare.py <영역> <쟁점목록.json> [하위경로 힌트]
쟁점목록.json: [{"id": "97누13184-1", "case": "97누13184", "set": "calibration",
                 "old_expect": "deny", "old_note": "…"}, …]
출력: docs/<영역>/ledger/<사건번호>.json (sentences의 class는 비어 있고 issues는 쟁점 뼈대)
이미 있는 파일은 건드리지 않는다.
"""
import sys
from common import *


def main():
    area, issues_path = sys.argv[1], sys.argv[2]
    hint = sys.argv[3] if len(sys.argv) > 3 else None
    issues = load_json(issues_path)
    by_case = {}
    for it in issues:
        by_case.setdefault(it['case'], []).append(it)
    missing = []
    for case, its in by_case.items():
        out = ROOT / 'docs' / area / 'ledger' / f'{case}.json'
        if out.exists():
            continue
        path = find_judgment(case, hint)
        if path is None:
            missing.append(case)
            continue
        meta, sents, sha = split_judgment(path)
        dump_json(out, {
            'case': case, 'area': area, 'module': module_name(case),
            'source': str(path.relative_to(PK)), 'source_sha256': sha,
            'court': meta.get('법원명'), 'date': meta.get('선고일자'), 'title': meta.get('사건명'),
            'translated_by': 'agent', 'human_reviewed': False,
            'sentences': sents,
            'issues': [{'id': it['id'], 'set': it['set'], 'old_expect': it.get('old_expect'),
                        'old_facts': it.get('old_facts'), 'old_note': it.get('old_note')} for it in its],
        })
    print(f'{len(by_case)} 판결, 원문 없음 {len(missing)}: {missing}')


if __name__ == '__main__':
    main()
