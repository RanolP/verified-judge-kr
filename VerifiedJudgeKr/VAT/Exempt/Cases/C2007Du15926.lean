import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2009-08-20 선고 2007두15926 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-08-20_2007두15926.md` (sha256 `a11b5f7114ff32ec…`).
문장 대장: `docs/vat26/ledger/2007두15926.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2007Du15926

namespace I1

/-!
## 쟁점 2007두15926-1 — 보정용

법원의 결론: 면세 대상이다
[s10] 원문: "위와 같은 원심의 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: leaseAfterRevocation, liquidationScope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "시설대여 용역을 계속 공급하면서" -/
  f1 : w.activity = .facilityLeasing
  /-- [s9] 원문: "시설대여업 등록 취소처분이 있은 후에" -/
  f2 : w.creditRegistered = true
  /-- [s9] 원문: "시설대여업 등록 취소처분이 있은 후에" -/
  f3 : w.registrationCancelled = true
  /-- [s9] 원문: "위 각 취소처분 전에 체결된 기존의 시설대여계약에 따라" -/
  f4 : w.contractBeforeCancellation = true
  /-- [s9] 원문: "영업인가 취소처분 및 시설대여업 등록 취소처분이 있은 후에" -/
  f5 : w.businessLicenceCancelled = true

theorem holding (w : World) (hf : Findings w) : w.leaseSpecialCircumstance ≠ some true → Exempt w := by
  intro hs
  have h : LeaseFinance w := ⟨hf.f1, hf.f2, fun _ => ⟨hf.f4, Or.inl ⟨hf.f5, hf.f4⟩, hs⟩⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .facilityLeasing
    creditRegistered := true
    registrationCancelled := true
    contractBeforeCancellation := true
    businessLicenceCancelled := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2007Du15926
