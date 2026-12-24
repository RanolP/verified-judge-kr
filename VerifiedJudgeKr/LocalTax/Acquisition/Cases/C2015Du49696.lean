import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2017-06-08 선고 2015두49696 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-06-08_2015두49696.md` (sha256 `657f04cca6f63bbd…`).
문장 대장: `docs/acq7/ledger/2015두49696.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2015Du49696

namespace I2

/-!
## 쟁점 2015두49696-2 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s21] 원문: "피고들의 이 사건 처분이 위법하다고 본 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: later_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 토지를 취득한 후에" -/
  f1 : w.subject = .property
  /-- [s21] 원문: "주택분양신탁계약을 원인으로 이 사건 토지를 취득한" -/
  f2 : w.registeredEarlier

theorem holding (w : World) (hf : Findings w) : ¬ Liable w := by
  simp [Liable, PropertyLiable, BuildingLiable, RedevelopmentLiable, ShareLiable, ShareEvent, CategoryLiable, TrustorLiable, Majority, Increased, SourceOk, IncorporationExcluded, CountedProperty, Acquired, AlreadyAcquired, ByTitle, ByPayment, Void, Undone, NonTaxed, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    registeredEarlier := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C2015Du49696
