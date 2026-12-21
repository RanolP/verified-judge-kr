#!/usr/bin/env python3
"""VerifiedJudgeKr.lean에 batch2 영역 모듈 import를 더한다(이미 있으면 건드리지 않는다)."""
import json, os
c = json.load(open('docs/batch2/clusters.json'))
src = open('VerifiedJudgeKr.lean').read()
add = []
for d, v in c.items():
    if not os.path.exists(f'docs/{d}/scores.json'):
        continue  # 채점까지 끝난 영역만
    m = v['module']
    for s in ['', 'Laws', 'Calibration', 'Validation', 'Holdout']:
        if os.path.exists('VerifiedJudgeKr/' + m.replace('.', '/') + s + '.lean'):
            line = f'import VerifiedJudgeKr.{m}{s}'
            if line + '\n' not in src and line not in add:
                add.append(line)
if add:
    open('VerifiedJudgeKr.lean', 'w').write(src.rstrip('\n') + '\n' + '\n'.join(add) + '\n')
print(len(add), 'imports added')
