"""판례 사실관계 TSV → Lean theorem 파일 (조문 공통).

사용:
  python -X utf8 scripts/gen_lean_cases.py <tsv> <출력 .lean> <import 모듈> <namespace> <판단 함수> <제목> [실패 목록 파일] [비교 함수] [비교 함수 실패 목록]

TSV 열(탭 구분, '#' 줄은 주석): id, date(YYYYMMDD), facts(Lean 구조체 필드), expect(Verdict 생성자 이름), note
실패 목록 파일에 있는 id는 `판단 함수 사실 ≠ 기대값`을 theorem으로 남긴다(재현 실패 기록).
"""
import sys, pathlib

tsv, out, imp, ns, fn, title = sys.argv[1:7]
def read_fails(i):
    out = set()
    if len(sys.argv) > i and pathlib.Path(sys.argv[i]).exists():
        for l in pathlib.Path(sys.argv[i]).read_text(encoding='utf-8').splitlines():
            l = l.split('#')[0].strip()
            if l:
                out.add(l)
    return out

fails = read_fails(7)
cmp_fn = sys.argv[8] if len(sys.argv) > 8 else None
cmp_fails = read_fails(9)

rows = []
for line in pathlib.Path(tsv).read_text(encoding='utf-8').splitlines():
    if not line.strip() or line.startswith('#'):
        continue
    c = line.split('\t')
    if len(c) != 5:
        sys.exit(f'{tsv}: 열 수가 5가 아님: {line!r}')
    rows.append(dict(zip(['id', 'date', 'facts', 'expect', 'note'], c)))

L = [f'import {imp}', '', '/-!', f'# {title}', '',
     f'`{pathlib.Path(tsv).as_posix()}`에서 생성했다. 직접 고치지 않는다.',
     '재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.', '-/', '',
     f'namespace {ns}', '', 'open Verdict', '']
for r in rows:
    L += [f'/-- {r["id"]} (선고 {r["date"]}). {r["note"]} -/',
          f'def «{r["id"]}» : Facts := {{ {r["facts"]} }}', '']
for r in rows:
    if r['id'] in fails:
        L.append(f'theorem «{r["id"]}_fail» : {fn} «{r["id"]}» ≠ {r["expect"]} := by decide')
    else:
        L.append(f'theorem «{r["id"]}_ok» : {fn} «{r["id"]}» = {r["expect"]} := by decide')
if cmp_fn:
    L += ['', f'/-! 비교: `{cmp_fn}`가 재현하면 `_{cmp_fn}`, 못 하면 `_{cmp_fn}_fails`. -/', '']
    for r in rows:
        if r['id'] in cmp_fails:
            L.append(f'theorem «{r["id"]}_{cmp_fn}_fails» : {cmp_fn} «{r["id"]}» ≠ {r["expect"]} := by decide')
        else:
            L.append(f'theorem «{r["id"]}_{cmp_fn}» : {cmp_fn} «{r["id"]}» = {r["expect"]} := by decide')
L += ['', '/-- (id, 사실, 판례 결론) 목록. -/', 'def expected : List (String × Facts × Verdict) := [']
L += [f'  ("{r["id"]}", «{r["id"]}», {r["expect"]}){"," if i < len(rows) - 1 else ""}' for i, r in enumerate(rows)]
L += [']', '', f'end {ns}', '']
pathlib.Path(out).write_text('\n'.join(L), encoding='utf-8')
print(f'{out}: {len(rows)} issues, fail {len([r for r in rows if r["id"] in fails])}')
