import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2026-08-12 선고 2026마6750 (채권압류및추심명령)

원문: precedent-kr `민사/대법원/대법원_2026-08-12_2026마6750.md` (sha256 `9ba2e119edd69134…`).
문장 대장: `docs/rehab152/ledger/2026마6750.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2026Ma6750

namespace I1

/-!
## 쟁점 2026마6750-1 — 보정용

법원의 결론: 공익채권이다
[s20] 원문: "위 원금채권 및 이에 대하여 간이회생절차개시결정 당일인 2024. 5. 24.부터 발생한 지연손해금 채권은 회생채권이 아닌 공익채권에 해당하고"

이 판결이 스스로 세운 법리로 증명함: wage_converted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "미사용 연차수당, 퇴직금 합계 14,828,075원을 지급받지 못함에 따라 2023. 7.경 채무자와 14,828,075원을 5회에 걸쳐 분할 변제받기로 합의하였다" -/
  f1 : w.wageConverted = some true

theorem holding (w : World) (hf : Findings w) : CommonClaim w := by
  exact common_of_wage w (Or.inr hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wageConverted := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2026마6750-2 — 보정용

법원의 결론: 공익채권이다
[s20] 원문: "간이회생절차개시결정 당일인 2024. 5. 24.부터 발생한 지연손해금 채권은 회생채권이 아닌 공익채권에 해당하고"

이 판결이 스스로 세운 법리로 증명함: wage_delay, wage_delay_same_day
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "채무자는 2024. 5. 24. 서울회생법원 2024간회합100065호로 간이회생절차개시결정을 받았고" -/
  f1 : w.commence = some 20240524
  /-- [s20] 원문: "위 원금채권 및 이에 대하여 간이회생절차개시결정 당일인 2024. 5. 24.부터 발생한 지연손해금 채권" -/
  f2 : w.wageDelayFrom = some 20240524

theorem holding (w : World) (hf : Findings w) : CommonClaim w := by
  apply common_of_wageDelay
  simp only [WageDelayCommon, hf.f1, hf.f2]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commence := some 20240524
    wageDelayFrom := some 20240524 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RehabFiling.Cases.C2026Ma6750
