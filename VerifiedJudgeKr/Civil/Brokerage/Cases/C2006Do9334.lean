import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2007-03-29 선고 2006도9334 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2007-03-29_2006도9334.md` (sha256 `474d6443e206148f…`).
문장 대장: `docs/broker33/ledger/2006도9334.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2006Do9334

namespace I1

/-!
## 쟁점 2006도9334-1 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s7] 원문: "이는 구 부동산중개업법이 금지하는 공인중개사자격증의 대여행위를 한 것에 해당한다"

이 판결이 스스로 세운 법리로 증명함: lending_substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "공인중개사자격증의 대여행위" -/
  f1 : w.charge = some .lending
  /-- [s7] 원문: "피고인 1은 자신이 성사시킨 계약에 관한 중개행위와 계약서 작성 등을 모두 스스로 하였고, 다만 계약서의 중개인란에 피고인 2의 인감을 날인하여" -/
  f2 : w.outsiderWorked = some true
  /-- [s7] 원문: "피고인들은 각자 자신이 성사시킨 계약의 중개료는 각자가 가지기로 약정한 사실" -/
  f3 : w.knewOutsider = some true
  /-- [s7] 원문: "피고인 1은 자신이 성사시킨 계약에 관한 중개행위" -/
  f4 : w.dealRole = some .intermediary
  /-- [s7] 원문: "피고인 1은 자신이 성사시킨 계약에 관한 중개행위와 계약서 작성 등을 모두 스스로 하였고" -/
  f5 : w.stage = some .forming

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "피고인 1은 자신이 성사시킨 계약에 관한 중개행위" -/
  a1 : ObjectOk w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Violation w := by
  simp only [Violation, hf.f1]
  exact ⟨hf.f2, hf.f3, brokerageAct_of_forming w ha.a1 hf.f4 hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .lending
    outsiderWorked := some true
    knewOutsider := some true
    dealRole := some .intermediary
    stage := some .forming
    object := some .building }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, ObjectOk, Obj.Covered]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006도9334-2 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s10] 원문: "피고인 1이 자신의 명함에 ‘○○○○○(이 사건 중개사무소의 상호임) 대표’라는 명칭을 기재하여 사용한 것은 공인중개사와 유사한 명칭을 사용한 것에 해당한다"

**미증명** (rule_gap): 공인중개사와 유사한 명칭의 사용을 금지하는 조항(옛 제28조·제38조 제2항 제7호, 현행 제8조)이 규칙과 Charge 어휘에 없다.
-/

end I2

end VJK.Civil.Brokerage.Cases.C2006Do9334
