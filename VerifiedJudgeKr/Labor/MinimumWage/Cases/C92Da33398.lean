import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 1993-05-27 선고 92다33398 (임금등)

원문: precedent-kr `민사/대법원/대법원_1993-05-27_92다33398.md` (sha256 `ab1bc2da7c63fa7a…`).
문장 대장: `docs/minwage6/ledger/92다33398.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C92Da33398

namespace I1

/-!
## 쟁점 92다33398-1 — 보정용

법원의 결론: 최저임금액에 미달하지 않는다
[s10] 원문: "지급받은 급여가 노동부 고시의 최저임금을 초과하는 원고의 경우 피고 회사가 취업규칙을 위반한 것이 아니며"

**미증명** (rule_gap): 최저임금법이 아니라 최저임금을 보장한다는 취업규칙 조항의 해석(제 수당을 포함한 총급여액으로 견준다)이 쟁점이다. 원심 인정에 따르면 이 업종에는 1990. 1. 1.부터 최저임금법이 적용되어 문제 된 1988. 2.~1989. 4.에는 제6조가 적용되지 않았다. 규칙은 취업규칙상 보장 조항을 담고 있지 않고, 연장·야간·휴일분을 뺀 금액으로 견주는 규칙을 그대로 쓰면 이 판결의 기준과 다르다. 월 소정근로시간과 가산 시간 수도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "고덕우성아파트 관리사무소의 아파트 경비원으로 일하다" -/
  f1 : w.taxi = some false
  /-- [s9] 원문: "원고가 1988.2.1. 공동주택의 관리를 영업으로 하는 피고 회사에 입사하여" -/
  f2 : w.workFrom = some 19880201
  /-- [s10] 원문: "1988.2.1.부터 1989.4.까지 사이에 지급받은 급여" -/
  f3 : w.workTo = some 19890430

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false
    workFrom := some 19880201
    workTo := some 19890430 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C92Da33398
