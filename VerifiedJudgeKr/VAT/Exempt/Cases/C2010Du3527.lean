import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2012-10-25 선고 2010두3527 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-10-25_2010두3527.md` (sha256 `b942c82c71fd9dd8…`).
문장 대장: `docs/vat26/ledger/2010두3527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2010Du3527

namespace I1

/-!
## 쟁점 2010두3527-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s12] 원문: "부가가치세 면제 대상에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: stateNameAccount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "국가로부터 국립공원시설의 관리 등을 위탁받아 자신의 명의와 계산으로 용역을 공급하는 것" -/
  f1 : w.account = some .own

theorem holding (w : World) (hf : Findings w) : ¬ GovernmentSupply w := by
  simp [GovernmentSupply, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    account := some .own }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두3527-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s23] 원문: "원고가 영위하는 국립공원 내 주차장운영업이 부가가치세가 면제되는 정부업무대행단체의 면세사업에 해당하지 않는다고 본 결론은 정당하므로"

**미증명** (no_facts): 시행령 제106조 제8항 단서 제7호(대통령령 제19329호)의 시행일은 부칙 제1조 단서에 따라 2006. 7. 1.인데 판결문에 과세기간(공급시기)이 없다. 빠진 사실: 공급일.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 국립공원 내에 주차장을 설치하고 그 운영업을 영위하는 것" -/
  f1 : w.activity = .parkingOperation
  /-- [s22] 원문: "시행규칙 조항에 따라 일단 면세사업의 범위에 포함되었다가" -/
  f2 : w.govAgentBody = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ d, w.supplyDate = some d → 20060701 ≤ d → ¬ AgentBodyExempt w := by
  intro d h1 h2 h
  obtain ⟨d2, h3, h4⟩ := h.2 hf.f1
  rw [h1] at h3
  injection h3 with h5
  subst h5
  exact Nat.not_lt.mpr h2 h4

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .parkingOperation
    govAgentBody := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C2010Du3527
