import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-11-09 선고 90누5320 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-09_90누5320.md` (sha256 `96ce6120216be31e…`).
문장 대장: `docs/gift45/ledger/90누5320.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu5320

namespace I2

/-!
## 쟁점 90누5320-2 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s13] 원문: "원심의 위와 같은 증거의 취사선택과정에 소론과 같이 채증법칙을 위반한 위법이 있다고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s13] 원문: "1983.3.7. 원고 1에게 이 사건 대지의 소유자명의를 신탁하여 소유권이전등기를 한 사실" -/
  f3 : w.regDate = some 19830307
  /-- [s13] 원문: "이 사건 대지" -/
  f4 : w.asset = .land
  /-- [s13] 원문: "원고 1에게 이 사건 대지의 소유자명의를 신탁하여 소유권이전등기를 한 사실" -/
  f5 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고 2 및 원고 3이 1983.3.7. 원고 1에게 이 사건 대지의 소유자명의를 신탁하여 소유권이전등기를 한 사실을 인정한 다음" -/
  a1 : w.ownerDiffers
  /-- [s13] 원문: "증여를 은폐하여 증여세를 회피할 목적으로 한것이 아니라는 원고들의 주장에 부합하는 증거들을 모두 믿을 수 없다는 취지로 판단하였는바" -/
  a2 : w.avoidance
  /-- [s13] 원문: "증여를 은폐하여 증여세를 회피할 목적으로 한것이 아니라는 원고들의 주장에 부합하는 증거들을 모두 믿을 수 없다는 취지로 판단하였는바" -/
  a3 : w.giftTaxAvoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_⟩
  · refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1, hf.f2, hf.f3]
    · simp [Target, Lacks, hf.f1, hf.f3, hf.f4]
    · simp [Recorded, hf.f5]
  · intro h; rcases h with h | h
    · exact h.2 ha.a2
    · rcases h.2.2 with h | h
      · exact h ha.a3
      · exact h ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19830307
    asset := .land
    record := .landRegistry
    ownerDiffers := True
    purposeOverall := True
    giftTaxAvoidance := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C90Nu5320
