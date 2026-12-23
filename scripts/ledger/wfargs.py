"""영역 워크플로(scripts/ledger/area_workflow.js)에 넘길 인자를 출력한다. 사용: python3 scripts/ledger/wfargs.py <영역>
이미 끝난 판결(모든 문장이 분류된 대장)은 묶음에서 뺀다."""
import sys
from common import *
from batches import batches

a = sys.argv[1]
v = load_json(ROOT / 'docs' / 'ledger_areas.json')['areas'][a]
done = {p.stem for p in (ROOT / 'docs' / a / 'ledger').glob('*.json')
        if all(s.get('class') for s in load_json(p)['sentences'])}
print(json.dumps({'area': a, 'lean_dir': v['lean_dir'], 'lean_ns': v['lean_ns'], 'rules_module': v['rules_module'],
                  'legacy_lean': v['legacy_lean'], 'legacy_scripts': v['legacy_scripts'],
                  'batches': batches(a, skip=done)}, ensure_ascii=False))
