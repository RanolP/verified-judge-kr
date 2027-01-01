"""영역별 이전 진행표 docs/ledger_progress.md를 만든다. 사용: python3 scripts/ledger/progress.py"""
from common import *

SETS = ['calibration', 'validation', 'holdout', 'holdout2', 'post_validation', 'post_holdout', 'transfer']
SET_KO = {'calibration': '보정용', 'validation': '검증용', 'holdout': 'hold-out', 'holdout2': 'hold-out2',
          'post_validation': '옛 검증용', 'post_holdout': '옛 hold-out', 'transfer': '이전 시험'}


def main():
    man = load_json(ROOT / 'docs' / 'ledger_areas.json')
    o = ['# 새 구조 이전 진행표', '',
         '`scripts/ledger/progress.py`가 만든다. 직접 고치지 않는다. 새 수치는 모두 사후 검증이다(판례를 이미 본 뒤의 결과).',
         '', '- 옛 재현: 옛 구조(`by decide`, 법적 판단을 입력으로 받음)에서 calibrated 규칙이 재현한 쟁점 수',
         '- 증명됨: 새 구조에서 인정사실·판단 전제와 규칙으로 법원 결론을 증명한 쟁점 수',
         '- 튼튼함: 그중 약점이 하나도 없는 쟁점 수(`docs/ledger_guide.md`의 "증명의 강도")',
         '- 판단 전제 없이: 그중 법원의 평가적 판단을 전제로 받지 않은 쟁점 수',
         '- 판단 전제 수: 증명된 쟁점이 전제로 받은 법원 판단의 개수',
         '- 약한 목표: 증명된 쟁점 가운데 목표가 결론보다 약한 것(요건 일부만 증명했거나, 막는 사유가 없다는 것까지는 증명하지 않음. `rules.json`의 `weak_goals`)',
         '- 상태: 완료(옛 파일 삭제, 루트에 연결) / 진행 중(대장 일부만 끝남) / 대기', '',
         '| 영역 | 세트 | 쟁점 | 옛 재현 | 증명됨 | 튼튼함 | 판단 전제 없이 | 판단 전제 수 | 같은 판결 법리 | 약한 목표 | 미증명 | 상태 |',
         '|---|---|---|---|---|---|---|---|---|---|---|---|']
    tot = {}
    for area in ['cit52'] + man['order']:
        d = ROOT / 'docs' / area
        old = load_json(d / 'old_results.json') if (d / 'old_results.json').exists() else {}
        sp = d / 'ledger_summary.json'
        if not sp.exists():
            n = sum(v['issues'] for v in old.values())
            o.append(f'| {area} | 전체 | {n} | | | | | | | | | 대기 |')
            continue
        s = load_json(sp)
        legacy = man['areas'].get(area, {}).get('legacy_scripts')
        done = not s['pending_cases'] and not (legacy and (ROOT / legacy).exists())
        state = '완료' if done else f'진행 중(남은 판결 {len(s["pending_cases"])})'
        for st in SETS:
            if st not in s['sets'] and st not in old:
                continue
            v, ov = s['sets'].get(st, {}), old.get(st, {})
            oc = ov.get('calibrated')
            row = [area, SET_KO[st], v.get('issues', 0), '' if oc is None else f'{oc}/{ov["issues"]}',
                   v.get('proved', 0), v.get('strong', 0), v.get('proved_pure', 0), v.get('assessments', 0), v.get('same_case', 0),
                   v.get('proved_weak', 0), v.get('unproved', 0), state]
            o.append('| ' + ' | '.join(str(x) for x in row) + ' |')
            if done:
                for k in ('issues', 'proved', 'strong', 'proved_pure', 'assessments', 'same_case', 'proved_weak', 'unproved'):
                    tot[k] = tot.get(k, 0) + v.get(k, 0)
                tot['old'] = tot.get('old', 0) + (oc or 0)
    if tot:
        o += ['', f'완료 영역 합계: 쟁점 {tot["issues"]}, 옛 재현 {tot["old"]}, 증명됨 {tot["proved"]}, 튼튼함 {tot["strong"]}, '
              f'판단 전제 없이 {tot["proved_pure"]}, 판단 전제 수 {tot["assessments"]}, '
              f'같은 판결 법리 {tot["same_case"]}, 약한 목표 {tot["proved_weak"]}, 미증명 {tot["unproved"]}']
    (ROOT / 'docs' / 'ledger_progress.md').write_text('\n'.join(o) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
