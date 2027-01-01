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

이 판결이 스스로 세운 법리로 증명함: farm_certificate, gift_contract, post_rescission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "농지를 각 증여받기로 하는 내용의 증여계약을 체결하고" -/
  f1 : w.cause = .gift
  /-- [s9] 원문: "농지를 각 증여받기로 하는 내용의 증여계약을 체결하고" -/
  f2 : w.buyerParty
  /-- [s9] 원문: "원고들이 1997. 1. 20. 그 부(父) 또는 외조부가 되는 소외 1로부터" -/
  f3 : w.date = 19970120
  /-- [s9] 원문: "위 소외 1과 사이에서 위 각 농지의 취득을 포기하기로 약정한 사실" -/
  f4 : w.postEvent = some .agreedRescission
  /-- [s9] 원문: "그 등기신청서가 반려되자 위 소외 1과 사이에서 위 각 농지의 취득을 포기하기로 약정한 사실" -/
  f5 : w.postAfter = some true
  /-- [s9] 원문: "농지취득자격증명을 발급받지 못하여" -/
  f6 : w.defect = some .noFarmCertificate

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ClaimStands w ∧ ¬ DefectVoids w := by
  refine ⟨?_, ⟨hf.f5, ?_⟩, ?_⟩
  · simp only [Acquired, hf.f1]
    exact Or.inr hf.f2
  · simp only [hf.f4]
    exact Or.inl (by rw [hf.f3]; decide)
  · simp [DefectVoids, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .gift
    buyerParty := True
    date := 19970120
    postEvent := some .agreedRescission
    postAfter := some true
    defect := some .noFarmCertificate }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C98Du14228
