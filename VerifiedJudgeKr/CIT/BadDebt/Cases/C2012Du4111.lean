import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2015-01-15 선고 2012두4111 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-01-15_2012두4111.md` (sha256 `9f60dee622342694…`).
문장 대장: `docs/cit34/ledger/2012두4111.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2012Du4111

namespace I1

/-!
## 쟁점 2012두4111-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s20] 원문: "이러한 원심의 판단은 정당하고"

**미증명** (rule_gap): 다툼은 합병으로 승계한 채권에 합병법인이 충당금을 설정해 손금산입하는 것이 허용되는지(실질과세·신의칙·부당행위 주장 포함)였다. 규칙에 이를 가르는 단계가 없다. 이전의 목표는 인정사실 세 개의 논리곱으로 정의한 술어라 다툼 없이 성립했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 2003. 9. 30. 자회사인 국민신용카드 주식회사" -/
  f1 : w.succeededByMerger = true
  /-- [s18] 원문: "국민카드는 위 의제사업연도에 대손충당금을 설정하지 아니하였고" -/
  f2 : w.predecessorReserved = false
  /-- [s18] 원문: "이 사건 대손충당금을 ‘합병관련대손충당금전입액 등’으로 계상한 사실" -/
  f3 : w.reserveBooked = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    succeededByMerger := true
    predecessorReserved := false
    reserveBooked := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2012Du4111
