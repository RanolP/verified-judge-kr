import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2025-10-16 선고 2025두33508 (취득세등부과처분취소[현물출자의 이행으로 취득한 부동산에 부과된 취득세의 취소를 구하는 사건])

원문: precedent-kr `세무/대법원/대법원_2025-10-16_2025두33508.md` (sha256 `06ad07edaddc6362…`).
문장 대장: `docs/acq7/ledger/2025두33508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2025Du33508

namespace I1

/-!
## 쟁점 2025두33508-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s24] 원문: "그때 이 사건 부동산의 사실상 취득에 따른 취득세 납세의무가 성립한다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: promoter_contribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "현물출자하기로 하여" -/
  f2 : w.cause = .sale
  /-- [s14] 원문: "원고가 이 사건 부동산을 원고의 설립등기일인 2020. 8. 12.에 취득하였음을 전제로" -/
  f3 : w.date = 20200812
  /-- [s10] 원문: "이 사건 부동산을 현물출자하기로 하여, 원고의 발기인으로서 2020. 4. 1. 정관을 작성하고" -/
  f4 : w.timing = some .promoterContribution
  /-- [s12] 원문: "원고는 2020. 8. 12. 이 사건 부동산 소재지를 본점소재지로, 부동산 임대업 등을 그 목적으로 하여 설립등기를 마치고" -/
  f5 : w.incorporationDay = some 20200812
  /-- [s13] 원문: "2020. 9. 3. 피고에게 100분의 75가 경감된 취득세 등을 신고·납부하고, 같은 날 이 사건 부동산에 관하여 현물출자를 원인으로 한 소유권이전등기를 마쳤다" -/
  f6 : w.regDay = some 20200903

theorem holding (w : World) (hf : Findings w) : AcquiredOn w w.date := by
  simp only [AcquiredOn, hf.f4, hf.f3]
  exact ⟨hf.f5, 20200903, hf.f6, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    date := 20200812
    timing := some .promoterContribution
    incorporationDay := some 20200812
    regDay := some 20200903 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2025Du33508
