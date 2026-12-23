import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2003-07-25 선고 2001다60392 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2003-07-25_2001다60392.md` (sha256 `5510471b1fee7003…`).
문장 대장: `docs/tort766/ledger/2001다60392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2001Da60392

namespace I1

/-!
## 쟁점 2001다60392-1 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s16] 원문: "피고의 소멸시효 주장을 신의성실의 원칙에 반한 권리남용이라고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: abuse_types
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "피고 소속 교도관들" -/
  f1 : w.debtor = .state
  /-- [s9] 원문: "피고는 위와 같은 교도관들의 고의·과실로 인한 각 불법행위로 인하여 원고가 입은 정신적 손해를 배상하여야 한다고 판단하고" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고의 권리행사가 피고 소속 교도관들에 의하여 사실상 불가능 혹은 현저히 곤란하게 되었다는 이유로" -/
  a1 : w.obstructed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DefenseBarred w := by
  exact Or.inl ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    obstructed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2001Da60392
