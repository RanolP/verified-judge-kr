import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2023-07-13 선고 2023도188 (근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/대법원_2023-07-13_2023도188.md` (sha256 `bff6241bcf3c53d5…`).
문장 대장: `docs/wage36/ledger/2023도188.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2023Do188

namespace I1

/-!
## 쟁점 2023도188-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s21] 원문: "구 퇴직급여법 제9조 위반죄가 성립한다"

이 판결이 스스로 세운 법리로 증명함: extension_default
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로자퇴직급여 보장법(2021. 4. 13. 법률 제18038호로 개정되기 전의 것) 제9조" -/
  f1 : w.charge = .rba
  /-- [s20] 원문: "공소외인의 퇴직일인 2021. 5. 28." -/
  f2 : w.endKind = some .retire
  /-- [s20] 원문: "공소외인의 퇴직일인 2021. 5. 28." -/
  f3 : w.endDate = some 20210528
  /-- [s20] 원문: "공소외인의 퇴직일인 2021. 5. 28. 공소외인과 퇴직금 중 일부는 2021. 6. 16.까지 지급하고 나머지는 그 이후 지급하기로 하는 합의를 한 사실" -/
  f4 : w.extAgreedOn = some 20210528
  /-- [s20] 원문: "피고인은 2021. 6. 16.까지 공소외인에게 퇴직금을 전혀 지급하지 않은 사실" -/
  f5 : w.unpaidThrough = some 20210616
  /-- [s21] 원문: "합의에 따라 연장된 지급기일까지 퇴직금을 지급하지 않았으므로" -/
  f6 : w.unpaidAtExtended = some true

theorem holding (w : World) (hf : Findings w) : Terminated w ∧ NonPayment w ∧ ¬ Extended w := by
  have _ := hf.f1
  have _ := hf.f4
  refine ⟨?_, ?_, not_extended_of_default w hf.f6⟩
  · simp [Terminated, hf.f2]
  · refine nonPayment_since1981 w hf.f3 (by decide) (Or.inr ?_)
    simp only [hf.f5, PeriodEndedBy, hf.f3]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    endKind := some .retire
    endDate := some 20210528
    extAgreedOn := some 20210528
    unpaidThrough := some 20210616
    unpaidAtExtended := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2023Do188
