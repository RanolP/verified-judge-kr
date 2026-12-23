import Lean

/-!
# 공통 기반

금액은 원 단위 정수(`Int`), 날짜는 `YYYYMMDD` 꼴의 자연수(`Date`)로 적는다.
Mathlib 없이 Lean 4 core만 쓴다.

## 판례 증명의 구조 (2026-12-23부터)

판례 하나(쟁점 하나)는 다음으로 이루어진다.

* `Findings w` : 법원이 인정한 사실 문장을 옮긴 명제 묶음. 필드마다 판결문 원문을 docstring으로 둔다.
* `Assessments w` : 원자 사실로 풀지 못한 평가적 판단. "법원의 판단을 전제로 받음"이라고 표시하고 개수를 센다.
* `holding` : 위 둘과 법령 규칙에서 판결 결론을 끌어낸 theorem.
* `consistent` : 위 가정을 모두 만족하는 구체적 모델이 있다는 theorem(가정이 모순이 아님).

전역 `axiom`은 쓰지 않는다. `#assert_no_extra_axioms`가 theorem이 Lean 표준 공리
(`propext`, `Classical.choice`, `Quot.sound`) 밖의 공리나 `sorry`에 기대지 않는지 빌드 때 검사한다.
직접 보려면 해당 파일에서 `#print axioms <theorem 이름>`을 실행한다.
-/

namespace VJK

/-- 원 단위 금액. -/
abbrev Won := Int

/-- `YYYYMMDD` 꼴 날짜. 예: `20070228`. 대소 비교가 날짜 순서와 같다. -/
abbrev Date := Nat

/-- 날짜의 연도. -/
def Date.year (d : Date) : Nat := d / 10000

open Lean Elab Command in
/-- `#assert_no_extra_axioms t` : `t`가 Lean 표준 공리 밖의 공리(`sorryAx` 포함)에 기대면 빌드를 실패시킨다. -/
elab "#assert_no_extra_axioms " id:ident : command => do
  let name ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let axioms ← liftCoreM <| collectAxioms name
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let extra := axioms.toList.filter (fun a => !allowed.contains a)
  unless extra.isEmpty do
    throwError "{name}: 허용되지 않은 공리에 기댄다: {extra}"

end VJK
