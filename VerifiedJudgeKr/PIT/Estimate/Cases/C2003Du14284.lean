import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2004-04-27 선고 2003두14284 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-04-27_2003두14284.md` (sha256 `24b2017fe63cf21a…`).
문장 대장: `docs/pit80/ledger/2003두14284.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2003Du14284

namespace I2

/-!
## 쟁점 2003두14284-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s9] 원문: "원심의 위와 같은 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: account_audit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외 1 명의의 예금계좌들로 입금된 금액" -/
  f1 : w.revenueFromAccounts = true
  /-- [s9] 원문: "의뢰인들로부터 사례비를 받는 것 이외에는 별다른 수입이 없는" -/
  f2 : w.noOtherIncomeSource = true

theorem holding (w : World) (hf : Findings w) : AccountAudit w := by
  exact ⟨hf.f1, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    revenueFromAccounts := true
    noOtherIncomeSource := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003두14284-3 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s12] 원문: "원심의 조치에는 표준소득률표의 해석 및 적용에 관하여 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: rate_text
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외 1이 지관으로 활동하며 얻은 수입금액에 점술업의 표준소득률을 곱하여 과세소득을 산정하였으니" -/
  f1 : w.categoryRateUsed = true
  /-- [s11] 원문: "후자의 점술업은 그 적용 범위 및 기준이 '작명, 관상, 점술, 무당 및 운명감정원'으로 특정되어 있는 점" -/
  f2 : w.rateText = [.naming, .physiognomy, .divination, .shaman, .fateReading]
  /-- [s12] 원문: "소외 1이 지관으로 활동하며 얻은 수입금액" -/
  f3 : w.trade = some .geomancy

theorem holding (w : World) (hf : Findings w) : RateBeyondText w := by
  refine ⟨hf.f1, by simp [hf.f2], .geomancy, hf.f3, by simp [hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    categoryRateUsed := true
    rateText := [.naming, .physiognomy, .divination, .shaman, .fateReading]
    trade := some .geomancy }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Estimate.Cases.C2003Du14284
