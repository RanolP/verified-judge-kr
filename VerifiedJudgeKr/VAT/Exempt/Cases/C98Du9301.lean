import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2000-07-04 선고 98두9301 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-07-04_98두9301.md` (sha256 `4c9bfe5fd51d71b3…`).
문장 대장: `docs/vat26/ledger/98두9301.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C98Du9301

namespace I2

/-!
## 쟁점 98두9301-2 — 보정용

법원의 결론: 면세 대상이다
[s10] 원문: "부가가치세 면제대상이 된다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: approvedIsRegistered
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "시민의 복리증진에 기여함을 목적으로 하고" -/
  f1 : w.purpose = some .generalPublic
  /-- [s8] 원문: "내무부장관의 설립인가를 받아" -/
  f2 : w.authorityApproved = true
  /-- [s8] 원문: "공영주차장 관리운영사업, 불법 주·정차 차량의 견인과 관리(노상방치차량의 수거 포함) 및 이의 부대사업을 목적사업으로 하여" -/
  f3 : w.forOwnPurpose = true
  /-- [s8] 원문: "운영경비로 충당하고 남은 금원을 춘천시에게 반환한" -/
  f4 : w.atCost = true

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have h : PublicOrgExempt w := ⟨hf.f2, hf.f1, hf.f3, Or.inr (Or.inl hf.f4)⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    purpose := some .generalPublic
    authorityApproved := true
    forOwnPurpose := true
    atCost := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C98Du9301
