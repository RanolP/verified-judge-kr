import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2024-07-25 선고 2022다204333 (소유권이전등기[공공건설임대주택의 임차인인 원고들이 임대사업자 지위를 승계한 새로운 임대사업자 또는 그 자와 신탁계약을 체결한 신탁회사 등을 상대로 구 임대주택법에서 정한 우선 분양전환권자의 지위에 기한 매도청구권의 행사에 따른 소유권이전등기 등을 청구한 사건])

원문: precedent-kr `민사/대법원/대법원_2024-07-25_2022다204333.md` (sha256 `d45a2225a91c74bb…`).
문장 대장: `docs/rent21/ledger/2022다204333.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2022Da204333

namespace I1

/-!
## 쟁점 2022다204333-1 — 보정용

법원의 결론: 매도청구권이 없다
[s13] 원문: "제21조 제8항에서 정한 매도청구권을 취득하였다고 보기 어렵다"

**미증명** (no_facts): 원고 1의 주택 소유·거주·입주일에 관한 사실이 판결문에 없고 "입주일 이후부터 분양전환 당시까지 무주택자인 임차인에 해당한다고 인정하기 어렵다"는 결론만 있다. 그 해당 여부(입주일의 해석)가 다툰 점이라 이 결론을 전제로 받으면 순환이다. 다른 자격 경로(부도 등, 원문을 확인하지 못한 호)와 임대사업자의 불응에 관한 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "제21조 제8항에서 정한 매도청구권을" -/
  f1 : w.citedLaw = some .act2008

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    citedLaw := some .act2008 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다204333-2 — 보정용

법원의 결론: 매도청구권이 있다
[s44] 원문: "원고 2가 피고 4를 상대로 매도청구권을 행사할 수 있다고 판단한 원심의 결론은 수긍할 수 있다"

**미증명** (no_facts): 임차인 쪽이 분양전환승인을 받았다는 사실(approvalByTenant)과 승인 뒤 임대사업자가 4개월 이상 응하지 않았다는 사실(landlordDeclined4)이 판결문에 없다. 다툰 점인 임대사업자 지위 승계인에 대한 행사는 규칙의 어휘에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "제21조 제8항에서 정한 매도청구권을" -/
  f1 : w.citedLaw = some .act2008

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "원고 2는 우선 분양전환권자로서" -/
  a1 : Eligible w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    residesAtConv := some true
    landlordDefault := some true
    citedLaw := some .act2008 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨by simp [model, World.base]⟩, ⟨⟨by simp [model, World.base], Or.inr (Or.inl ⟨by simp [model, World.base], by simp [model, World.base], by simp [TenancyOk, model, World.base], Or.inl (by simp [Governs, model, World.base])⟩)⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2022Da204333
