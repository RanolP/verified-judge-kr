import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-05-31 선고 2014두13706 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-05-31_2014두13706.md` (sha256 `ebc7926a0f2c7095…`).
문장 대장: `docs/acq7/ledger/2014두13706.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2014Du13706

namespace I1

/-!
## 쟁점 2014두13706-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s18] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "과점주주(총 발행주식의 79.67%)가 되었다는 이유로 구 지방세법 제105조 제6항을 적용하여" -/
  f1 : w.subject = .shares
  /-- [s14] 원문: "총 발행주식의 79.67%" -/
  f2 : w.ratioAfter = 7967
  /-- [s17] 원문: "2005. 5. 30.까지 본인 또는 제3자 명의로 소외 7 회사의 발행주식 전부를 보유한 1인 주주였으므로" -/
  f3 : w.priorMax = 10000

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    ratioAfter := 7967
    priorMax := 10000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2014Du13706
