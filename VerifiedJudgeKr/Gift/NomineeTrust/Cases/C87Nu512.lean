import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-11-24 선고 87누512 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-11-24_87누512.md` (sha256 `ba0a4466a63da9dd…`).
문장 대장: `docs/gift45/ledger/87누512.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C87Nu512

namespace I1

/-!
## 쟁점 87누512-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s20] 원문: "구 상속세법 제32조의2의 증여로 의제될 수 없고"

**미증명** (no_facts): ¬ Deemed w에는 ¬ OldTrust w, 곧 신탁법상 신탁이 아니라는 판단(¬ w.statutoryTrust)이 필요하다. 판결문은 '위 각 등재가 신탁법상의 신탁에 의하였다거나 … 인정할 증거가 없고'라고만 했고(s19), 신탁법상 신탁이 아니라고 적극적으로 판단한 구절은 없다. 증거가 없다는 구절을 부정 판단으로 받지 않았다. 타인 명의 등기형·명의개서 해태형에 해당하지 않는다는 것과 일방적 등재라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세법(1981.12.31. 법률 제3474호로 개정되기 전의 것) 제32조의2" -/
  f1 : w.lawBefore = some 3474
  /-- [s19] 원문: "소외 금강개발주식회사의 주주명부에 원고명의로 등재되어 있는 주식은 그 등재가 위 상속세법 개정전에 이루어진 것이고" -/
  f2 : ∃ d, w.regDate = some d ∧ d < 19820101
  /-- [s19] 원문: "소외 금강개발주식회사의 주주명부에 원고명의로 등재되어 있는 주식" -/
  f3 : w.asset = .share
  /-- [s19] 원문: "소외 금강개발주식회사의 주주명부에 원고명의로 등재되어 있는 주식" -/
  f4 : w.record = .shareRegister
  /-- [s19] 원문: "원고의 승낙을 받음이 없이 일방적으로 위 각 소외회사의 주주명부에 원고명의로 등재하였고" -/
  f5 : w.consent = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ NameLent w ∧ ¬ Neglect w ∧ Unilateral w := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have h1 := h.1
    simp [Has, hf.f1] at h1
  · intro h
    have h1 := h.1
    simp [citeHas, hf.f1] at h1
  · simp [Unilateral, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 3474
    regDate := some 19811231
    asset := .share
    record := .shareRegister
    consent := some false }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19811231, rfl, by decide⟩, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 87누512-2 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s20] 원문: "소외 주식회사 명성식품의 주식에 관하여는 소외 김철호가 합의없이 원고의 명의를 도용한 것이 명백하여 개정상속세법의 같은 규정을 적용할 수 없으며"

이 판결이 스스로 세운 법리로 증명함: unilateral
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고의 승낙을 받음이 없이 일방적으로 위 각 소외회사의 주주명부에 원고명의로 등재하였고" -/
  f1 : w.consent = some false
  /-- [s19] 원문: "소외 주식회사 명성식품의 주주명부에 원고명의로 등재되어 있는 주식은 개정상속세법 시행이후에 등재된 것이기는 하지만" -/
  f2 : ∃ d, w.regDate = some d ∧ 19820101 ≤ d
  /-- [s19] 원문: "소외 주식회사 명성식품의 주주명부에 원고명의로 등재되어 있는 주식" -/
  f3 : w.asset = .share
  /-- [s19] 원문: "소외 주식회사 명성식품의 주주명부에 원고명의로 등재되어 있는 주식" -/
  f4 : w.record = .shareRegister
  /-- [m4] 원문: "상속세법(1981.12.31. 법률 제3474호) 제32조의2" -/
  f5 : w.lawAs = some 3474

theorem holding (w : World) (hf : Findings w) : Unilateral w := by
  have _ := hf.f2
  simp [Unilateral, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawAs := some 3474
    regDate := some 19820101
    asset := .share
    record := .shareRegister
    consent := some false }

theorem consistent : Findings model := by
  exact ⟨rfl, ⟨19820101, rfl, by decide⟩, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 87누512-3 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s20] 원문: "원고에게 증여세가 부과될 여지가 없으므로"

이 판결이 스스로 세운 법리로 증명함: payer_is_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "소외 주식회사 크리스챤 신문사의 주주명부에 원고명의로 등재되어 있는 주식" -/
  f1 : w.asset = .share
  /-- [s19] 원문: "소외 주식회사 크리스챤 신문사의 주주명부에 원고명의로 등재되어 있는 주식" -/
  f2 : w.record = .shareRegister
  /-- [s19] 원문: "원고가 그 대금을 납입하여 적법하게 취득한 것으로서" -/
  f3 : w.funding = .nomineeOwn

theorem holding (w : World) (hf : Findings w) : ¬ Deemed w := by
  intro h
  rcases h with h | h | h
  · have h1 := h.2.2.2
    simp [hf.f3] at h1
  · have h1 := h.2.2.2.1
    simp [hf.f3] at h1
  · have h1 := h.2.1
    simp [hf.f3] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    record := .shareRegister
    funding := .nomineeOwn }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.NomineeTrust.Cases.C87Nu512
