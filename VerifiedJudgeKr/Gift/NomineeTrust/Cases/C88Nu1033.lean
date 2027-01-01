import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1988-09-06 선고 88누1033 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-09-06_88누1033.md` (sha256 `c87481cf2ac193d1…`).
문장 대장: `docs/gift45/ledger/88누1033.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu1033

namespace I1

/-!
## 쟁점 88누1033-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s10] 원문: "원고명의의 소유권이전등기에 관하여 증여로 의제하여 증여세를 부과한 피고의 처분을 적법하다고 한 원심판단은 정당"

이 판결이 스스로 세운 법리로 증명함: simple_trust_after_1982
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "1983.12.31. 또는 1984.1.16.에 1983.12.17.부터 1984.1.14. 사이에 매매한 것처럼 하여 원고 단독명의로 소유권이전등기를 마친 사실" -/
  f3 : ∃ d, w.regDate = some d ∧ (d = 19831231 ∨ d = 19840116)
  /-- [s8] 원문: "상속재산인 위 토지에 관하여는" -/
  f4 : w.asset = .land
  /-- [s8] 원문: "원고 단독명의로 소유권이전등기를 마친 사실" -/
  f5 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "정씨가 그의 상속분인 위 토지 중 2분의 1지분에 관하여 원고 앞으로 명의신탁한데 대하여" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w := by
  obtain ⟨d, hd, hor⟩ := hf.f3
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp only [Has, hf.f1, hf.f2, hd]
    rcases hor with h | h <;> subst h <;> exact Or.inr (by decide)
  · simp only [Target, hf.f4, Lacks, hf.f1, hd]
    rcases hor with h | h <;> subst h <;> decide
  · simp [Recorded, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19831231
    asset := .land
    record := .landRegistry
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨19831231, rfl, Or.inl rfl⟩, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu1033
