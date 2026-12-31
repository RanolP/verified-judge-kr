import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2026-01-15 선고 2025두31007 (임대주택분양전환승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2026-01-15_2025두31007.md` (sha256 `ed47e992ddf06713…`).
문장 대장: `docs/rent21/ledger/2025두31007.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2025Du31007

namespace I1

/-!
## 쟁점 2025두31007-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s27] 원문: "구 임대주택법 제21조 제2항, 제4항, 제5항 등의 규정을 적용하여 임차인 또는 임차인대표회의의 분양전환 승인신청에 대하여 분양전환 승인을 할 수 있다고 해석된다"

**미증명** (vocab_gap): 법원은 개정 공공주택 특별법 제50조의3과 구 임대주택법 제21조 제2항이 함께 적용된다고 했다. 규칙의 Governs는 적용 법을 하나만 정하고, 이 법리는 임차인 자격(DefaultTrack) 안에만 들어 있어 승인 근거 조문을 말하는 목표가 없다. 법원은 임차인의 자격을 결론내지 않았다. 적용 법이 다툰 점이어서 basis(.cited)를 적으면 순환이고, 그 법리(default_survives)도 이 판결이 출처다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "이 사건 아파트 중 분양전환이 완료되지 아니한 세대의 분양전환에 관하여" -/
  f1 : w.basis = some .pending2021

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .pending2021 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025두31007-2 — 검증용(사후 검증)

법원의 결론: 그 사정으로는 분양전환승인이 위법하지 않다(승인할 수 있다)
[s45] 원문: "구 임대주택법 제21조 제2항에 기초한 이 사건 처분을 할 수 있다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: approval_again
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "[2] 구 임대주택법(2015. 8. 28. 법률 제13499호 민간임대주택에 관한 특별법으로 전부 개정되기 전의 것) 제21조" -/
  f1 : w.basis = some (.cited .act2008)
  /-- [s48] 원문: "원고가 1년 6개월을 초과하여 이 사건 융자금에 대한 이자를 내지 아니하여" -/
  f2 : w.landlordDefault = some true

theorem holding (w : World) (hf : Findings w) : DefaultApprovalGround w := by
  exact ⟨hf.f2, Or.inl (by simp [Governs, basisLaw, hf.f1])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some (.cited .act2008)
    landlordDefault := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2025두31007-3 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s48] 원문: "구 임대주택법 제21조 제2항에서 규정한 임대사업자의 ‘부도 등’이 발생하였다고 판단하였다"

**미증명** (vocab_gap): 순환: 부도 등에 해당하는지가 다툰 점인데 규칙에서 그것은 원자 사실 landlordDefault 하나여서, 적으면 결론을 전제로 받는 것이 된다. 이자를 내지 않은 기간(1년 6개월 초과)을 따로 적을 필드가 없고, 부도 등에 해당한다는 목표도 없다.
-/

end I3

namespace I4

/-!
## 쟁점 2025두31007-4 — 검증용(사후 검증)

법원의 결론: 그 사정으로는 분양전환승인이 위법하지 않다(승인할 수 있다)
[s52] 원문: "임차인이 아니라고 하여 이 사건 처분이 위법하게 되는 것은 아니라고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: approval_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s52] 원문: "임차인 중 일부가 구 임대주택법 제21조 제2항에 해당하는 임차인이 아니라고 하여" -/
  f1 : w.objection = some .tenantNotEligible

theorem holding (w : World) (hf : Findings w) : w.objection ≠ none ∧ ¬ ObjectionRelevant w := by
  refine ⟨by simp [hf.f1], ?_⟩
  rintro ⟨o, ho, hr⟩
  rw [hf.f1] at ho
  cases ho
  exact hr

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    objection := some .tenantNotEligible }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.RentalConversion.Cases.C2025Du31007
