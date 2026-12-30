import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2018-03-29 선고 2014다30858 (임금)

원문: precedent-kr `민사/대법원/대법원_2018-03-29_2014다30858.md` (sha256 `7df5c278673e103d…`).
문장 대장: `docs/cba32/ledger/2014다30858.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2014Da30858

namespace I1

/-!
## 쟁점 2014다30858-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하다
[s16] 원문: "직장폐쇄의 개시 또는 유지의 정당성에 관한 법리를 오해하는 등의 위법이 없다"

**미증명** (other): 순환: 아산공장 직장폐쇄 개시의 상당성(defensive)이 원고들의 상고이유로 다툰 점 자체다. 쟁의행위 개시일을 말하는 구절도 없다. 개시할 무렵 쟁의행위로 힘의 균형이 깨졌다는 구절은 평가 안에 섞여 있어 순서(lockoutAfterStrike)의 사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고가 2011. 5. 18. 아산공장에 대한 직장폐쇄를 개시할 무렵" -/
  f1 : w.lockoutOn = some 20110518

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lockoutOn := some 20110518 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다30858-2 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하다
[s16] 원문: "직장폐쇄의 개시 또는 유지의 정당성에 관한 법리를 오해하는 등의 위법이 없다"

**미증명** (other): 순환: 2011. 6. 14. 복귀 의사 통지 뒤에도 유지한 것이 정당한지(defensive)가 원고들의 상고이유로 다툰 점 자체다. 복귀 의사의 진정성이 의심된다는 것도 다툰 평가다. 쟁의행위 개시일 구절이 없어 StrikeFirst도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 2011. 6. 14. 원고들 노조로부터 업무복귀 의사를 통지받았으나" -/
  f1 : w.returnDeclared = some true
  /-- [s13] 원문: "아산공장에 대한 직장폐쇄를 그대로 유지한 것" -/
  f2 : w.lockoutKept = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    returnDeclared := some true
    lockoutKept := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014다30858-3 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s21] 원문: "직장폐쇄의 개시 또는 유지의 정당성에 관한 법리를 오해하고 이유가 없거나 모순되는 등의 위법이 없다"

**미증명** (other): 순환: 영동공장 직장폐쇄의 상당성(defensive = some false)이 피고의 상고이유로 다툰 점 자체다. 판결문은 "그 판시와 같은 사정"이라고만 하고 영동공장의 직장폐쇄일이나 경과를 적지 않아 옮길 사실도 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2014다30858-4 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s21] 원문: "직장폐쇄의 개시 또는 유지의 정당성에 관한 법리를 오해하고 이유가 없거나 모순되는 등의 위법이 없다"

**미증명** (other): 순환: 2011. 7. 12. 이후의 유지가 방어수단으로서 상당성을 잃은 공격적 직장폐쇄인지(defensive = some false)가 피고의 상고이유로 다툰 점 자체다. 쟁의행위를 중단했다고 말하는 구절도 없다. 변질(Turned)의 사실 요건 가운데 복귀 의사 표시와 직장폐쇄 계속만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고가 2011. 7. 12. 원고들 노조로부터 2차로 업무복귀 의사를 통지받은 때" -/
  f1 : w.returnDeclared = some true
  /-- [s19] 원문: "아산공장에 대한 직장폐쇄를 유지한 것" -/
  f2 : w.lockoutKept = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.returnDeclared = some true ∧ w.lockoutKept = some true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    returnDeclared := some true
    lockoutKept := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Labor.CollectiveAgreement.Cases.C2014Da30858
