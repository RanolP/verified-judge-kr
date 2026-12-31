import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-05-07 선고 96누341 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-07_96누341.md` (sha256 `f1efe22790d1b920…`).
문장 대장: `docs/pit96/ledger/96누341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu341

namespace I1

/-!
## 쟁점 96누341-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s12] 원문: "피고가 이 사건 실지양도차익을 금 15,000,000원으로 보아 부과처분한 것은 위법하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1989. 2. 11. 소외 2에게 이 사건 분양권을 분양대금 8,000,000원이 불입된 상태에서 권리금 15,000,000원을 합한 금 23,000,000원에 양도한 사실" -/
  f1 : w.transferDate = some 19890211
  /-- [s9] 원문: "이 사건의 양도대상 자산인 아파트 분양권은 부동산을 취득할 수 있는 권리로서" -/
  f2 : w.asset = .realtyRight
  /-- [s8] 원문: "1994. 7. 27. 원고에 대하여 양도소득세 금 10,800,000원 및 방위세 금 2,160,000원을 부과 고지한 사실" -/
  f3 : w.assessDate = some 19940727
  /-- [s11] 원문: "피고는 이 사건 부과처분에 있어 분양권의 실지양도가액을 금 23,000,000원으로 보고 그 실지취득가액은 원고가 불입한 분양대금 8,000,000원이라고 하여 그 차액을 실지양도차익으로 결정한 사실" -/
  f4 : w.assessed = .actual
  /-- [s12] 원문: "달리 기록상 실지취득가액을 확인할 수도 없는" -/
  f5 : w.acqPrice = none
  /-- [s8] 원문: "권리금 15,000,000원을 합한 금 23,000,000원에 양도한 사실" -/
  f6 : w.transferPrice = some 23000000
  /-- [s8] 원문: "원고가 1988. 5. 26.경 서울 동작구 (주소 생략) 일대에 추진중이던 한국외환은행 제5차 직장주택조합 조합원인 소외 1로부터 그가 분양받게 될 32평형 아파트를 취득할 수 있는 권리(이하 이 사건 분양권이라고 한다)를 취득하였다가" -/
  f7 : ∃ a, w.acqDate = some a ∧ 19880101 ≤ a ∧ a ≤ 19881231
  /-- [s9] 원문: "구 소득세법시행령(1989. 8. 1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항" -/
  f8 : w.decreeBefore = some 12767
  /-- [s9] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제4항" -/
  f9 : w.lawBefore = some 4803

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "재산제세사무처리규정(국세청훈령 제1026호 1988. 11. 8.) 제72조 제3항 제2호는 위 소득세법시행령 제170조 제4항 제2호가 정하는 경우의 하나로서 부동산을 취득할 수 있는 권리를 양도한 때를 규정하고 있으므로" -/
  a1 : w.directiveDeal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inr (Or.inl hf.f2)⟩
  have hD : ¬ EraD w := fun h => by have h2 := h.2; simp [LawHas, Has, hf.f1] at h2
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, hf.f3]⟩
  simp only [Unlawful, hf.f4]
  exact Or.inr ⟨hS, not_filing_of_unprovable w hD (.unclear (Or.inr hf.f5)), Or.inl (not_deal_of_acq w hB hf.f5)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19890211
    asset := .realtyRight
    assessDate := some 19940727
    assessed := .actual
    transferPrice := some 23000000
    acqDate := some 19880526
    decreeBefore := some 12767
    lawBefore := some 4803
    directiveDeal := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨19880526, rfl, by decide, by decide⟩, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C96Nu341
