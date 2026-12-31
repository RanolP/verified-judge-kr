import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2006-09-08 선고 2004두8170 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2004두8170.md` (sha256 `50450c92ae7ee2ad…`).
문장 대장: `docs/cit40/ledger/2004두8170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2004Du8170

namespace I2

/-!
## 쟁점 2004두8170-2 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s12] 원문: "피고의 이 부분 법인세 부과처분은 적법하다고 판단"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "3,533,990,000원은 1992 사업연도에 손금 및 익금으로 산입되어야 함에도, 이를 1993 사업연도 손금 및 익금에 산입한" -/
  a1 : w.wrongYearIncome = some 3533990000
  /-- [s12] 원문: "3,533,990,000원은 1992 사업연도에 손금 및 익금으로 산입되어야 함에도, 이를 1993 사업연도 손금 및 익금에 산입한" -/
  a2 : w.wrongYearCost = some 3533990000

theorem holding (w : World) (ha : Assessments w) : BaseUnaffected w := by
  exact ⟨_, _, ha.a1, ha.a2, fun income cost => by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wrongYearIncome := some 3533990000
    wrongYearCost := some 3533990000 }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2004Du8170
