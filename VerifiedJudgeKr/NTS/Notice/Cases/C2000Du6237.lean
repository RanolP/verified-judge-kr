import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2002-07-23 선고 2000두6237 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-07-23_2000두6237.md` (sha256 `80a60f7006021351…`).
문장 대장: `docs/ntc9/ledger/2000두6237.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C2000Du6237

namespace I5

/-!
## 쟁점 2000두6237-5 — 보정용

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s20] 원문: "원고 2에 대한 이 사건 처분이 적법하다고 판단한 것은 자산소득합산과세의 납세고지에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: aggregation_both, other_income
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "위 원고가 종합소득세 과세표준확정신고를 함에 있어" -/
  f1 : w.tax = some .income
  /-- [s18] 원문: "소외 2의 부동산임대소득금액을 위 원고의 종합소득금액에 합산과세하여" -/
  f2 : w.aggregated = true
  /-- [s18] 원문: "소외 2의 자산소득의 내용 및 소외 2가 위 원고와 연대하여 납부할 세액 등을 기재하지 아니한 사실" -/
  f3 : .aggregation ∈ w.missing

theorem holding (w : World) (hf : Findings w) : (∀ c ∈ w.cureFacts, c = .otherIncome) → Unlawful w := by
  intro h
  refine ⟨.aggregation, .aggregation hf.f1 hf.f2, Or.inl hf.f3, ?_⟩
  rintro ⟨c, hc, hx⟩
  rw [h c hc] at hx
  exact hx

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .income
    aggregated := true
    missing := [.aggregation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.NTS.Notice.Cases.C2000Du6237
