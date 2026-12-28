import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2018-06-28 선고 2017다221150 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2018-06-28_2017다221150.md` (sha256 `0d700e5e8db1afb9…`).
문장 대장: `docs/rent21/ledger/2017다221150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da221150

namespace I1

/-!
## 쟁점 2017다221150-1 — 보정용

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s24] 원문: "위 규정이 강행규정인지 여부를 불문하고 위 원고들이 위 조항에 근거하여 피고에게 부당이득반환청구를 할 수는 없다"

**미증명** (rule_gap): 제21조 제7항이 이 매각에 적용되는지가 다툰 점이고, 법원은 우선분양전환권자가 6개월 이상 응하지 않아 매각된 세대라는 주장·증명이 없었다는 이유로 적용을 부정했다. 증명책임은 규칙이 다루지 않으며, "주장·증명이 없었다"를 ¬ Lapsed로 옮기면 구절보다 더 말하는 것이고 순환이다. 2008년 법이 적용되고 불응 소멸 뒤의 매각이 아니면 가격 상한을 받지 않는다는 데까지 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "분양전환받을 당시 우선분양전환권을 가지는 임차인들이 아니었다" -/
  f1 : w.priorityBuyer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Governs w .act2008 → ¬ Lapsed w → ¬ PriceRegulated w := by
  intro g hl
  exact not_regulated_of_nonpriority w g (by decide) hf.f1 (fun _ => hl)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorityBuyer := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다221150-2 — 보정용

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s34] 원문: "약 1,000만 원은 실질적으로는 분양전환가격에 포함된다고 판단함으로써"

**미증명** (vocab_gap): 공사비 명목으로 받은 돈이 분양전환가격에 포함되는지를 나타내는 어휘가 없다. 포함 여부(따라서 초과 여부)가 다툰 점이라 exceedsJudged로 받으면 순환이다. 계약 가격·정당한 가격의 금액, 전용면적, 공공건설임대주택이라는 사실도 원고 1 내지 60에 관해 적혀 있지 않다.
-/

end I2

end VJK.Civil.RentalConversion.Cases.C2017Da221150
