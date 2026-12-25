import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1998-12-08 선고 98두14228 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-12-08_98두14228.md` (sha256 `579950160940d913…`).
문장 대장: `docs/acq7/ledger/98두14228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C98Du14228

namespace I1

/-!
## 쟁점 98두14228-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: rescission_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "농지를 각 증여받기로 하는 내용의 증여계약을 체결하고" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "농지를 각 증여받기로 하는 내용의 증여계약을 체결하고" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "농지를 각 증여받기로 하는 내용의 증여계약을 체결하고" -/
  f3 : w.buyerParty
  /-- [s9] 원문: "1997. 1. 20. 그 부(父)" -/
  f4 : w.date = 19970120

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "농지취득의 원인이 되는 법률행위의 효력을 발생시키는 요건은 아니므로" -/
  a1 : ¬ w.contractVoid

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Acquired w ∧ ¬ Undone w ∧ ¬ w.contractVoid := by
  refine ⟨?_, ?_, ha.a1⟩ <;>
    simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .gift
    buyerParty := True
    date := 19970120 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C98Du14228
