"""영역의 판결을 작업 묶음으로 나눈다(문장 수 기준). 사용: python3 scripts/ledger/batches.py <영역> [묶음당 문장 수=260] [묶음당 판결 수=6]"""
import sys
from common import *


def batches(area, max_sent=260, max_cases=6, skip=()):
    out, cur, n = [], [], 0
    for lp in sorted((ROOT / 'docs' / area / 'ledger').glob('*.json')):
        led = load_json(lp)
        if led['case'] in skip:
            continue
        k = len(led['sentences'])
        if cur and (n + k > max_sent or len(cur) >= max_cases):
            out.append(cur)
            cur, n = [], 0
        cur.append(led['case'])
        n += k
    if cur:
        out.append(cur)
    return out


if __name__ == '__main__':
    a = sys.argv[1]
    b = batches(a, *[int(x) for x in sys.argv[2:4]])
    print(json.dumps(b, ensure_ascii=False))
