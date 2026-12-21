#!/usr/bin/env python3
"""각 batch2 영역 README 끝에 scores.json의 수치를 그대로 옮긴 절을 붙인다(다시 돌리면 그 절만 바꾼다).

사람이나 설계 에이전트가 쓴 본문은 건드리지 않는다. 수치는 전부 scores.json에서 기계로 읽는다.
"""
import json, os

MARK = '<!-- batch2-scores:start -->'
END = '<!-- batch2-scores:end -->'
NAME = {'calibration': '보정용(2000~2014)', 'validation': '검증용(2015~, 규칙 고정 후)', 'holdout': 'hold-out(2000 전, 규칙 고정 후)'}


def section(d):
    s = json.load(open(f'docs/{d}/scores.json'))
    out = [MARK, '## 채점 결과(scores.json에서 기계 생성)', '',
           '규칙·추출 지침·변환 스크립트는 고정(freeze) 커밋 뒤로 고치지 않았다. '
           '"대조 전"은 추출 그대로의 채점, "대조 후"는 판결문 대조(`review.json`)에서 원문 인용이 확인된 정정을 골라내지 않고 전부 반영한 채점이다. '
           '위 본문의 표에 빈칸이 있으면 이 표가 최종 수치다.', '',
           '| 집합 | 판결 | 쟁점 | `literal` | `calibrated` | 대조 전 `calibrated` | 정정(반영/기각) |',
           '|---|---|---|---|---|---|---|']
    for part in ['calibration', 'validation', 'holdout']:
        x = s.get(part)
        if not x:
            continue
        a, l = x['calibrated'], x['literal']
        r = x.get('raw_calibrated', a)
        rv = x.get('review', '')
        rv = rv.replace('#APPLIED ', '').replace(' REJECTED ', '/') if rv else '대조 없음'
        out.append(f"| {NAME[part]} | {x['judgments']} | {a['issues']} | {l['ok']} | {a['ok']} | {r['ok']}/{r['issues']} | {rv} |")
    v = s.get('validation')
    out.append('')
    if v and v['calibrated']['issues']:
        a = v['calibrated']
        out.append(f"검증용 가운데 이 작업 전에 한 번도 열지 않은 판결의 쟁점만 세면 {a['clean_ok']}/{a['clean_issues']}이다. "
                   f"나머지 {a['issues'] - a['clean_issues']}개는 이전 작업에서 열어 본 판결이라 사후 검증이다(`docs/batch2/opened_before.json`).")
    else:
        out.append('검증용에서 채점할 쟁점이 나오지 않았다. 이 영역의 조문은 커버리지에 세지 않는다.')
    out.append('보정용 수치는 그 판결들을 보고 규칙을 만든 결과라 검증 근거가 아니다. 실패 목록은 `scripts/' + d + '/*_fail.txt`.')
    out.append(END)
    return '\n'.join(out) + '\n'


for d in json.load(open('docs/batch2/clusters.json')):
    if not os.path.exists(f'docs/{d}/scores.json'):
        continue
    p = f'docs/{d}/README.md'
    t = open(p).read()
    if MARK in t:
        t = t[:t.index(MARK)].rstrip('\n') + '\n\n' + t[t.index(END) + len(END):].lstrip('\n')
    t = t.rstrip('\n') + '\n\n' + section(d)
    open(p, 'w').write(t)
    print(d)
