import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 제주지방법원 1997-07-10 선고 96가합1807 (임금)

원문: precedent-kr `민사/하급심/제주지방법원_1997-07-10_96가합1807.md` (sha256 `155dfafdc6e8c5be…`).
문장 대장: `docs/cba32/ledger/96가합1807.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C96GaHap1807

namespace I1

/-!
## 쟁점 96가합1807-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄 기간의 임금 지급의무를 면하지 못한다
[s30] 원문: "위와 같은 직장폐쇄로는 그 폐쇄기간 동안의 임금지급의무를 면할 수 없으므로"

**미증명** (other): 순환: 직장폐쇄가 방어수단으로 상당한지(defensive)가 바로 다툰 점이다. 법원은 준법운행 3일 만의 전격적 폐쇄, 34일의 기간, 비조합원 차량의 운행 허용, 교섭태도를 종합해 정당성을 부정했고, 규칙에는 그 사실들에서 방어성을 끌어내는 길이 없다. 쟁의행위 뒤의 직장폐쇄여서 Preemptive는 서지 않고, 노조가 쟁의행위를 중단하고 복귀 의사를 표시했다는 사실도 없어 Turned도 서지 않는다. 쟁의행위 뒤의 폐쇄라는 점과 청구 임금이 폐쇄기간의 것이라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "같은 달 17. 오전 위 노동조합임시총회에서 조합원 100명 중 78명이 참석하여 75명이 찬성한 가운데 태업할 것을 결의, 위 노동위원회와 제주시청에 쟁의행위 신고를 하고, 그 때부터" -/
  f1 : w.actionStart = some 19950817
  /-- [s16] 원문: "1995. 8. 20. 04:00경 위 노동위원회와 제주시청에 직장폐쇄 신고를 하고 그 때부터" -/
  f2 : w.lockoutOn = some 19950820
  /-- [s18] 원문: "직장폐쇄기간인 1995. 8. 20.부터 다음달 22.까지 34일간의 임금에 대하여는 무노동무임금 원칙을 적용하여 이를 지급하지 아니하였다" -/
  f3 : w.lockoutWage = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w ∧ w.lockoutWage = some true := by
  exact ⟨Or.inr ⟨_, _, hf.f1, hf.f2, by decide⟩, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actionStart := some 19950817
    lockoutOn := some 19950820
    lockoutWage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 96가합1807-2 — 검증용(사후 검증)

법원의 결론: 쟁의행위가 찬반투표·조정 절차에서 정당성을 잃지 않는다
[s23] 원문: "원고들이 가입된 노조가 적법하게 조합원 과반수의 찬성, 쟁의발생 신고, 냉각기간을 거쳐서 쟁의행위에 돌입하였고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "같은 달 17. 오전 위 노동조합임시총회에서 조합원 100명 중 78명이 참석하여 75명이 찬성한 가운데 태업할 것을 결의, 위 노동위원회와 제주시청에 쟁의행위 신고를 하고, 그 때부터" -/
  f1 : w.strikeOn = some 19950817
  /-- [s15] 원문: "1995. 8. 16. 노동쟁의조정법 제14조 소정의 냉각기간을 거쳐" -/
  f2 : w.coolingMet = some true
  /-- [s15] 원문: "조합원 100명 중 78명이 참석하여 75명이 찬성한 가운데" -/
  f3 : w.members = some 100
  /-- [s15] 원문: "조합원 100명 중 78명이 참석하여 75명이 찬성한 가운데" -/
  f4 : w.yes = some 75

theorem holding (w : World) (hf : Findings w) : MajorityYes w ∧ MediationDone w := by
  exact ⟨Or.inr ⟨100, 75, hf.f3, hf.f4, by decide⟩, _, hf.f1, Or.inr ⟨by decide, hf.f2⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeOn := some 19950817
    coolingMet := some true
    members := some 100
    yes := some 75 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C96GaHap1807
