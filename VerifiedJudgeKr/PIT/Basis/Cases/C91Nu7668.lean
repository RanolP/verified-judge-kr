import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1992-04-24 선고 91누7668 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-24_91누7668.md` (sha256 `ffd3b06f28c8e1d9…`).
문장 대장: `docs/pit96/ledger/91누7668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C91Nu7668

namespace I1

/-!
## 쟁점 91누7668-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s12] 원문: "이 사건 부동산의 실지취득가액이 확인된다고 판단한 원심판결은 채증법칙 위배 내지 실질과세의 원칙에 대한 법리오해의 위법이 있어"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "이 사건 부동산은 원고가 1987.6.29. 이를 소외 주식회사 한양파이프에 금 950,000,000원에 양도하였다" -/
  f1 : w.transferDate = some 19870629
  /-- [s7] 원문: "이 사건 부동산은 원고가 1987.6.29. 이를 소외 주식회사 한양파이프에" -/
  f2 : w.asset = .realty
  /-- [s7] 원문: "소외 주식회사 조흥은행으로부터 이 사건 부동산과 기계기구를 일괄하여 금 755,000,000원에 매수하는 매매계약을 체결하면서" -/
  f3 : w.acquiredFrom = .corporation
  /-- [s7] 원문: "소외 주식회사 한양파이프에 금 950,000,000원에 양도하였다" -/
  f4 : w.transferredTo = .corporation
  /-- [s8] 원문: "위 금 248,613,260원을 실지취득가액으로, 위 금 950,000,000원에서 위 건물부분의 부가가치세를 제한 금 897,269,862원을 실지양도가액으로 인정하여 양도차익을 산정한 후 이 사건 부과처분을 한 사실" -/
  f5 : w.assessed = .actual
  /-- [m1] 원문: "구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항 제1호" -/
  f6 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "당초의 계약시에 이 사건 부동산만의 실지거래가액을 구분하여 매수하지 않고 일괄하여 매수하였다가 그 후에 편의에 의하여 형식상 이 사건 부동산에 대한 매매가액을 정한 것에 불과한 경우" -/
  a1 : w.acqUnfixed = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  have hD : ¬ EraD w := fun h => by have h2 := h.2; simp [LawHas, Has, hf.f1] at h2
  simp only [Unlawful, hf.f5]
  exact Or.inr ⟨hS, not_filing_of_unprovable w hD (.noAcqPrice ha.a1), Or.inr (Or.inr ha.a1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19870629
    acquiredFrom := .corporation
    transferredTo := .corporation
    assessed := .actual
    decreeBefore := some 12767
    acqUnfixed := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C91Nu7668
