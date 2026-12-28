import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2005-06-09 선고 2004도7218 (근로기준법위반·폭력행위등처벌에관한법률위반(야간·공동폭행)·노동조합및노동관계조정법위반)

원문: precedent-kr `형사/대법원/대법원_2005-06-09_2004도7218.md` (sha256 `9b36a5fb63be2429…`).
문장 대장: `docs/cba32/ledger/2004도7218.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2004Do7218

namespace I1

/-!
## 쟁점 2004도7218-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하다
[s24] 원문: "직장폐쇄를 계속 유지한 것이 위법하다고 볼 수 없고"

**미증명** (other): 순환: 부분파업 통지 뒤에도 직장폐쇄를 유지한 것이 정당한지(w.defensive)가 검사의 상고이유로 다툰 점이다. 법원은 경영위기, 노조의 요구사항, 재파업 개연성, 파업종료확인서 거부 등을 종합해 평가했고, 이 사정에서 w.defensive를 끌어내는 규칙은 없다. 쟁의행위 뒤의 직장폐쇄라는 점(StrikeFirst)과, 상당성이 있다고 할 때의 임금 면책만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2002. 11. 7. 파업을 시작하였고" -/
  f1 : w.actionStart = some 20021107
  /-- [s14] 원문: "파업을 시작하였고, 이에 대응하여 사용자인" -/
  f2 : w.lockoutAfterStrike = some true
  /-- [s24] 원문: "직장폐쇄를 계속 유지한 것" -/
  f3 : w.lockoutKept = some true
  /-- [s24] 원문: "직장폐쇄 기간 중 파업에 참가한 근로자에 대하여 임금을 지급하지 않았다고" -/
  f4 : w.lockoutWage = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w := by
  exact Or.inl hf.f2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actionStart := some 20021107
    lockoutAfterStrike := some true
    lockoutKept := some true
    lockoutWage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도7218-2 — 검증용(사후 검증)

법원의 결론: 직장폐쇄 뒤의 퇴거 요구에 응하지 않은 것이 퇴거불응이 된다
[s76] 원문: "건조물침입죄 또는 퇴거불응죄를 구성하고"

**미증명** (other): 순환: 2002. 11. 15. 당시의 직장폐쇄가 적법했는지는 같은 판결에서 검사가 다툰 점(-1)이라 '적법하게 직장폐쇄가 이루어지고 있었음'(s75)을 전제로 받지 않았다. 또 판결문은 피해자가 '계속하여 사업장 내로 진입을 시도'했다고만 하고 사업장에 머물렀다고 하지 않아 w.stayed를 옮길 수 없다. 법원도 건조물침입죄 또는 퇴거불응죄라고 택일적으로 말했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "파업을 시작하였고, 이에 대응하여 사용자인" -/
  f1 : w.lockoutAfterStrike = some true
  /-- [s76] 원문: "피고인의 퇴거 요구에도 응하지 않은 채" -/
  f2 : w.evictionAsked = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lockoutAfterStrike := some true
    evictionAsked := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2004Do7218
