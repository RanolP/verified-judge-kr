"""대장에 하급심 판결문(원심 a, 제1심 b)의 문장을 더한다.

사용: python3 scripts/ledger/add_lower.py <영역>
입력: docs/<영역>/lower_courts.json  [{"sc": 대법원 사건번호, "lower": 원심 사건번호, "files": [...],
                                        "first": [[제1심 사건번호, [파일…]], …]}, …]
이미 lower_sources가 있는 대장은 건드리지 않는다.
"""
import sys
from common import *


def main():
    area = sys.argv[1]
    n = 0
    for r in load_json(ROOT / 'docs' / area / 'lower_courts.json'):
        if not r.get('files'):
            continue
        lp = ROOT / 'docs' / area / 'ledger' / f'{r["sc"]}.json'
        led = load_json(lp)
        if led.get('lower_sources'):
            continue
        srcs = [('a', '원심', r['lower'], r['files'][0])]
        for case, files in r.get('first', []):
            if files:
                srcs.append(('b', '제1심', case, files[0]))
                break
        led['lower_sources'] = []
        for key, level, case, f in srcs:
            meta, sents, sha = split_judgment(PK / f, key)
            led['lower_sources'].append({'key': key, 'level': level, 'case': case, 'court': meta.get('법원명'),
                                         'date': meta.get('선고일자'), 'source': f, 'source_sha256': sha})
            led['sentences'] += sents
        dump_json(lp, led)
        n += 1
    print(f'{n}개 대장에 하급심 문장을 더함')


if __name__ == '__main__':
    main()
