"""영역 이전을 마무리한다: 대장 전부 다시 생성, 집계, 옛 파일 삭제, 루트 import 교체.

사용: python3 scripts/ledger/finalize.py <영역> [<영역> …]
미분류 문장이 남은 판결이 있으면 아무것도 지우지 않고 멈춘다. 빌드·커밋은 하지 않는다.
"""
import subprocess, sys
from common import *


def run(*a):
    r = subprocess.run(a, cwd=ROOT, capture_output=True, text=True)
    if r.returncode:
        sys.exit(f'실패: {" ".join(a)}\n{r.stdout}\n{r.stderr}')
    return r.stdout


def main():
    areas = load_json(ROOT / 'docs' / 'ledger_areas.json')['areas']
    todo = sys.argv[1:]
    for area in todo:
        for lp in sorted((ROOT / 'docs' / area / 'ledger').glob('*.json')):
            run('python3', 'scripts/ledger/build.py', area, lp.stem)
        run('python3', 'scripts/ledger/summary.py', area, '--write')
        s = load_json(ROOT / 'docs' / area / 'ledger_summary.json')
        if s['pending_cases']:
            sys.exit(f'{area}: 끝나지 않은 판결 {s["pending_cases"]}')
    root = ROOT / 'VerifiedJudgeKr.lean'
    lines = root.read_text(encoding='utf-8').splitlines()
    for area in todo:
        a = areas[area]
        dead = {p[:-5].replace('/', '.') for p in a['legacy_lean']}
        lines = [l for l in lines if not (l.startswith('import ') and l.split()[1] in dead)]
        new = [f'import {a["rules_module"]}', f'import {a["rules_module"].rsplit(".", 1)[0]}.Cases']
        lines += [l for l in new if l not in lines]
        ex = [p for p in a['legacy_lean'] if (ROOT / p).exists()]
        if ex:
            run('git', 'rm', '-q', '-f', *ex)
        if (ROOT / a['legacy_scripts']).exists():
            run('git', 'rm', '-q', '-r', '-f', a['legacy_scripts'])
            import shutil
            shutil.rmtree(ROOT / a['legacy_scripts'], ignore_errors=True)
    root.write_text('\n'.join(lines) + '\n', encoding='utf-8')
    run('python3', 'scripts/ledger/progress.py')
    print('마무리:', todo)


if __name__ == '__main__':
    main()
