"""법인세법 제52조 판례 사실관계 표 → Lean 파일 생성.

사용: python -X utf8 scripts/cit52_cases.py
  - scripts/cit52_calibration.tsv 를 읽어 VerifiedJudgeKr/CIT52/Calibration.lean 을 만든다.
  - scripts/cit52_validation.tsv 가 있으면 VerifiedJudgeKr/CIT52/Validation.lean 도 만든다.

TSV 열(탭 구분, '#'으로 시작하는 줄은 주석):
  id       사건번호-쟁점 (예: 2005두9415-2)
  date     선고일 YYYYMMDD (기록용. 버전 선택에는 쓰지 않는다)
  L        "법률 제N호로 개정되기 전의 것"의 N, 없으면 -
  D        "대통령령 제N호로 개정되기 전의 것"의 N, 없으면 -
  fy       문제된 첫 사업연도 개시일 YYYYMMDD, 모르면 -
  act      거래일 YYYYMMDD, 모르면 -
  facts    Facts 나머지 필드(Lean 구조체 필드 문법, 쉼표 구분)
  expect   deny | noDeny | undetermined
  note     판결 근거 요약
"""
import pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent

def opt(v):
    return 'none' if v == '-' else f'some {v}'

def load(path):
    rows = []
    for line in path.read_text(encoding='utf-8').splitlines():
        if not line.strip() or line.startswith('#'):
            continue
        cols = line.split('\t')
        if len(cols) != 9:
            sys.exit(f'{path}: 열 수가 9가 아님: {line!r}')
        rows.append(dict(zip(['id', 'date', 'L', 'D', 'fy', 'act', 'facts', 'expect', 'note'], cols)))
    return rows

def render(rows, module, title, doc, rule_name):
    out = [f'import VerifiedJudgeKr.CIT52.Statute', '', '/-!', f'# {title}', '', doc, '-/', '',
           'namespace VJK.CIT52', f'namespace {module}', '', 'open Verdict', '']
    for r in rows:
        name = f'«{r["id"]}»'
        out += [f'/-- {r["id"]} (선고 {r["date"]}). {r["note"]} -/',
                f'def {name} : Facts :=',
                f'  {{ citation := {{ lawBefore := {opt(r["L"])}, decreeBefore := {opt(r["D"])} }},',
                f'    fyStart := {opt(r["fy"])}, actDate := {opt(r["act"])},',
                f'    {r["facts"]} }}',
                '']
    out += ['/-- 판례 결론(대법원이 내린 부당행위계산 부인 여부). -/',
            'def expected : List (String × Facts × Verdict) := [']
    out += [f'  ("{r["id"]}", «{r["id"]}», {r["expect"]}){"," if i < len(rows) - 1 else ""}'
            for i, r in enumerate(rows)]
    out += [']', '']
    return out, rows

def main():
    cal = load(ROOT / 'scripts' / 'cit52_calibration.tsv')
    out, _ = render(cal, 'Calibration', '보정용 판례 (2000~2014년 선고)',
                    '이 판례들로 `calibrated` 규칙의 요건을 채웠다. 사실관계 표는 `scripts/cit52_calibration.tsv`에서 생성한다.\n'
                    '각 쟁점마다 `calibrated`가 판례 결론을 재현한다는 theorem을 둔다.\n'
                    '`literal`(문언 규칙)이 재현하지 못하는 쟁점은 그 실패도 theorem으로 남겨 보정의 효과를 보인다.',
                    'calibrated')
    for r in cal:
        out += [f'theorem «{r["id"]}_calibrated» : calibrated «{r["id"]}» = {r["expect"]} := by decide']
    out += ['']
    lit_fail = [r for r in cal if r['id'] in LITERAL_FAIL]
    for r in cal:
        if r['id'] in LITERAL_FAIL:
            out += [f'theorem «{r["id"]}_literal_fails» : literal «{r["id"]}» ≠ {r["expect"]} := by decide']
        else:
            out += [f'theorem «{r["id"]}_literal» : literal «{r["id"]}» = {r["expect"]} := by decide']
    out += ['', 'end Calibration', 'end VJK.CIT52', '']
    (ROOT / 'VerifiedJudgeKr' / 'CIT52' / 'Calibration.lean').write_text('\n'.join(out), encoding='utf-8')
    print(f'calibration: {len(cal)} issues, literal fails {len(lit_fail)}')

    vpath = ROOT / 'scripts' / 'cit52_validation.tsv'
    if vpath.exists():
        val = load(vpath)
        out, _ = render(val, 'Validation', '검증용 판례 (2015년 이후 선고)',
                        '보정을 마친 `calibrated` 규칙을 고치지 않고 적용한다. 이 판례들은 보정에 쓰지 않았다.\n'
                        '규칙이 판례 결론을 재현하면 `_pass`, 재현하지 못하면 그 불일치를 `_fail` theorem으로 남긴다.',
                        'calibrated')
        for r in val:
            if r['id'] in VALIDATION_FAIL:
                out += [f'theorem «{r["id"]}_fail» : calibrated «{r["id"]}» ≠ {r["expect"]} := by decide']
            else:
                out += [f'theorem «{r["id"]}_pass» : calibrated «{r["id"]}» = {r["expect"]} := by decide']
        out += ['', 'end Validation', 'end VJK.CIT52', '']
        (ROOT / 'VerifiedJudgeKr' / 'CIT52' / 'Validation.lean').write_text('\n'.join(out), encoding='utf-8')
        print(f'validation: {len(val)} issues, fail {len([r for r in val if r["id"] in VALIDATION_FAIL])}')

    hpath = ROOT / 'scripts' / 'cit52_holdout.tsv'
    if hpath.exists():
        ho = load(hpath)
        out, _ = render(ho, 'Holdout', '새 hold-out 판례 (규칙 고정 후 연 1990년대 대법원·하급심·2026년 대법원)',
                        '보정·검증이 끝난 `calibrated` 규칙을 고치지 않고 적용한다. 목록(docs/cit52/holdout.json)은 판결을 열기 전에 고정했다.\n'
                        '규칙이 판례 결론을 재현하면 `_pass`, 재현하지 못하면 그 불일치를 `_fail` theorem으로 남긴다.',
                        'calibrated')
        for r in ho:
            if r['id'] in HOLDOUT_FAIL:
                out += [f'theorem «{r["id"]}_fail» : calibrated «{r["id"]}» ≠ {r["expect"]} := by decide']
            else:
                out += [f'theorem «{r["id"]}_pass» : calibrated «{r["id"]}» = {r["expect"]} := by decide']
        out += ['', 'end Holdout', 'end VJK.CIT52', '']
        (ROOT / 'VerifiedJudgeKr' / 'CIT52' / 'Holdout.lean').write_text('\n'.join(out), encoding='utf-8')
        print(f'holdout: {len(ho)} issues, fail {len([r for r in ho if r["id"] in HOLDOUT_FAIL])}')

def read_list(name):
    p = ROOT / 'scripts' / name
    if not p.exists():
        return set()
    return {l.split('#')[0].strip() for l in p.read_text(encoding='utf-8').splitlines() if l.split('#')[0].strip()}

LITERAL_FAIL = read_list('cit52_literal_fail.txt')
VALIDATION_FAIL = read_list('cit52_validation_fail.txt')
HOLDOUT_FAIL = read_list('cit52_holdout_fail.txt')

if __name__ == '__main__':
    main()
