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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "동액을 익금에 산입한 사실, 위 부외부채 8,833,750,000원은 1992년 말 이전에 발생한 3,533,990,000원과 1993년에 증가한 5,299,760,000원으로 구성되어 있으며, 1992년 말 이전의 부외부채 3,533,990,000원은 1992년 말까지 사채이자로 1,178,575,000원이 지출되었고 나머지 2,355,415,000원은 그 사용처가 분명하지 않으나 1992년 말까지 모두 지출된 사실" -/
  f1 : w.priorDebtIncome = some 3533990000
  /-- [s11] 원문: "이를 손금에 산입하는 한편, 그에 상당하는 자산이 누락되었다는 이유로 동액을 익금에 산입한 사실, 위 부외부채 8,833,750,000원은 1992년 말 이전에 발생한 3,533,990,000원과 1993년에 증가한 5,299,760,000원으로 구성되어 있으며, 1992년 말 이전의 부외부채 3,533,990,000원은 1992년 말까지 사채이자로 1,178,575,000원이 지출되었고 나머지 2,355,415,000원은 그 사용처가 분명하지 않으나 1992년 말까지 모두 지출된 사실" -/
  f2 : w.priorDebtCost = some 3533990000

theorem holding (w : World) (hf : Findings w) : LawfulDespiteError w := by
  exact ⟨_, _, hf.f1, hf.f2, fun income cost => by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDebtIncome := some 3533990000
    priorDebtCost := some 3533990000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C2004Du8170
