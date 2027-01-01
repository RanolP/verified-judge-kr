import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1997-07-11 선고 96누17486 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-11_96누17486.md` (sha256 `9a05010c3cff4531…`).
문장 대장: `docs/acq7/ledger/96누17486.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C96Nu17486

namespace I1

/-!
## 쟁점 96누17486-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s23] 원문: "원고가 이 사건 철도차량 취득에 대한 취득세 납세의무자라고 본 원심의 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: lessor_buyer, strict_exempt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 철도차량에 관한 매매계약을 체결하고" -/
  f1 : w.subject = .property
  /-- [s12] 원문: "이 사건 철도차량에 관한 매매계약을 체결하고" -/
  f2 : w.cause = .sale
  /-- [s12] 원문: "원고가 철도차량 제조자와 이 사건 철도차량에 관한 매매계약을 체결하고" -/
  f3 : w.buyerParty
  /-- [s12] 원문: "그 대금을 지급한 후" -/
  f4 : w.paidInFull
  /-- [s37] 원문: "원고 등 소속 시설대여회사에 이를 알린 사실" -/
  f5 : w.acquirer = some .leasingCompany

theorem holding (w : World) (hf : Findings w) : ¬ StateAcquirer w ∧ (¬ Excepted w → Liable w) := by
  refine ⟨by simp [StateAcquirer, hf.f5], ?_⟩
  intro he
  refine liable_of_acquired hf.f1 ?_ ?_ he
  · simp only [Acquired, hf.f2]
    exact Or.inr ⟨hf.f3, Or.inl hf.f4⟩
  · simp [NonTaxed, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    buyerParty := True
    paidInFull := True
    acquirer := some .leasingCompany }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C96Nu17486
