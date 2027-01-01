import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1987-03-10 선고 85누1001 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-10_85누1001.md` (sha256 `ac327e57db528c02…`).
문장 대장: `docs/gift45/ledger/85누1001.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C85Nu1001

namespace I1

/-!
## 쟁점 85누1001-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s16] 원문: "실질소유자와 명의자가 의사소통하에 그와 같은 등기를 한 이상 위 증여의제의 규정이 적용되어야 한다고 할 것인 바"

이 판결이 스스로 세운 법리로 증명함: simple_trust_after_1982
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "13필지의 토지" -/
  f3 : w.asset = .land
  /-- [s8] 원문: "같은 소외인들의 명의로 각 소유권이전등기를 마친" -/
  f4 : w.record = .landRegistry
  /-- [s8] 원문: "1982.3.8부터 1983.2.16까지 사이에 같은 소외인들의 명의로 각 소유권이전등기를 마친" -/
  f5 : ∃ d, w.regDate = some d ∧ 19820308 ≤ d ∧ d ≤ 19830216
  /-- [s16] 원문: "실질소유자와 명의자가 의사소통하에 그와 같은 등기를 한 이상" -/
  f6 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "실질소유자와 명의자가 의사소통하에 그와 같은 등기를 한 이상" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Unilateral w := by
  refine ⟨?_, ?_⟩
  · have _ := hf.f6
    obtain ⟨d, hd, hlo, hhi⟩ := hf.f5
    refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp only [Has, hf.f1, hf.f2, hd]
      exact Or.inr (Nat.le_trans (by decide) hlo)
    · simp only [Target, hf.f3, Lacks, hf.f1, hd]
      exact Nat.lt_of_le_of_lt hhi (by decide)
    · simp [Recorded, hf.f4]
  · simp [Unilateral, hf.f6]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19820308
    asset := .land
    record := .landRegistry
    consent := some true
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, ⟨19820308, rfl, by decide, by decide⟩, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C85Nu1001
