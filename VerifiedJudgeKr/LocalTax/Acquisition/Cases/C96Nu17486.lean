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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 철도차량에 관한 매매계약을 체결하고" -/
  f1 : w.subject = .property
  /-- [s12] 원문: "이 사건 철도차량에 관한 매매계약을 체결하고" -/
  f2 : w.cause = .sale
  /-- [s12] 원문: "이 사건 철도차량에 관한 매매계약을 체결하고" -/
  f3 : w.buyerParty
  /-- [s12] 원문: "그 대금을 지급한 후" -/
  f4 : w.paidInFull

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "원고가 이 사건 시설대여계약으로 국(철도청)의 지위를 승계하였다거나 원고에 대한 취득세 부과가 실질적으로 국에 대하여 취득세를 부과한 것과 같다고 볼 수는 없으므로" -/
  a1 : ¬ w.stateAcquirer

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Acquired w ∧ ¬ w.stateAcquirer := by
  refine ⟨?_, ha.a1⟩
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    buyerParty := True
    paidInFull := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C96Nu17486
