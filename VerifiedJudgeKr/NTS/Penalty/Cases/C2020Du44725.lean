import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2021-01-28 선고 2020두44725 (부가가치세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2021-01-28_2020두44725.md` (sha256 `522987a4c963d9bf…`).
문장 대장: `docs/nts48/ledger/2020두44725.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2020Du44725

namespace I2

/-!
## 쟁점 2020두44725-2 — 검증용(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s42] 원문: "그 의무 위반을 탓할 수 없는 정당한 사유가 있다고 보기 어렵다"

이 판결이 스스로 세운 법리로 증명함: own_reading
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "면제대상이라고 보고, 이에 대한 부가가치세 신고를 하지 않았다" -/
  f1 : w.selfReadExempt = true
  /-- [s14] 원문: "이에 대한 부가가치세 신고를 하지 않았다" -/
  f2 : w.reportedShort = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "세법해석상 의의로 인한 견해의 대립이 있었다고 인정할 수 있는 정도에 이르렀다고 보기는 어렵다" -/
  a1 : ¬ w.viewConflict

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotExcusing w .ownInterpretation := by
  exact .ownReading hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    selfReadExempt := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2020두44725-3 — 검증용(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s42] 원문: "그 의무 위반을 탓할 수 없는 정당한 사유가 있다고 보기 어렵다"

이 판결이 스스로 세운 법리로 증명함: own_reading
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "면제대상이라고 보고, 이에 대한 부가가치세 신고를 하지 않았다" -/
  f1 : w.selfReadExempt = true
  /-- [s14] 원문: "이에 대한 부가가치세 신고를 하지 않았다" -/
  f2 : w.reportedShort = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s45] 원문: "세법해석상 의의로 인한 견해의 대립이 있었다고 인정할 수 있는 정도에 이르렀다고 보기는 어렵다" -/
  a1 : ¬ w.viewConflict

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotExcusing w .ownInterpretation := by
  exact .ownReading hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    selfReadExempt := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C2020Du44725
