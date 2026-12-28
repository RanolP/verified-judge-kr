import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2017-04-07 선고 2013다101425 (임금(직장폐쇄 유지의 정당성 상실 여부))

원문: precedent-kr `민사/대법원/대법원_2017-04-07_2013다101425.md` (sha256 `fcc9015f607c00b2…`).
문장 대장: `docs/cba32/ledger/2013다101425.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Da101425

namespace I1

/-!
## 쟁점 2013다101425-1 — 보정용

법원의 결론: 직장폐쇄가 정당하다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 되고"

**미증명** (other): 순환: 직장폐쇄 개시가 방어수단으로 상당한지(defensive)가 원고들의 상고이유로 다툰 점 자체다. 쟁의행위 개시 뒤의 직장폐쇄라는 것(StrikeFirst)만 날짜로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2010. 6. 25.부터 2010. 8. 20.까지 약 2개월에 걸쳐 부분파업, 잔업 및 특근 거부, 전면파업 등의 형태로 진행된 것" -/
  f1 : w.actionStart = some 20100625
  /-- [s11] 원문: "2010. 8. 23. 07:00경부터 상신지회 노조원 전원에 대하여 실시한 이 사건 직장폐쇄" -/
  f2 : w.lockoutOn = some 20100823

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w := by
  exact Or.inr ⟨_, _, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actionStart := some 20100625
    lockoutOn := some 20100823 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다101425-2 — 보정용

법원의 결론: 직장폐쇄가 정당하지 않다
[s15] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 된다"

**미증명** (other): 순환: 2010. 9. 28. 이후 유지의 상당성(defensive = some false)과 복귀 의사의 진정성(genuineReturn)이 쌍방 상고이유로 다툰 점 자체다. 판결문은 상당성이 없어 위법하다고 할 뿐 이 사건에 관해 공격적 직장폐쇄라고 명시하지도 않는다. 변질(Turned)의 사실 요건인 쟁의행위 중단, 복귀 의사 표시, 직장폐쇄 계속만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2010. 9. 15. 경북지방노동위원회에 쟁의행위 철회신고를 제출한 점" -/
  f1 : w.strikeStopped = some true
  /-- [s14] 원문: "다음 날부터 피고에게 여러 차례 근로복귀 의사를 표명하는 서면을 보내고" -/
  f2 : w.returnDeclared = some true
  /-- [s14] 원문: "2010. 9. 28.부터 2010. 10. 19.까지 22일간 이 사건 직장폐쇄를 계속 유지한 것" -/
  f3 : w.lockoutKept = some true
  /-- [s14] 원문: "그 기간 동안 피고의 원고들에 대한 임금지불의무" -/
  f4 : w.lockoutWage = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.strikeStopped = some true ∧ w.returnDeclared = some true ∧ w.lockoutKept = some true := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    strikeStopped := some true
    returnDeclared := some true
    lockoutKept := some true
    lockoutWage := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2013Da101425
