import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1984-03-27 선고 84도182 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1984-03-27_84도182.md` (sha256 `e6fe6e19a62c2984…`).
문장 대장: `docs/traffic3/ledger/84도182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C84Do182

namespace I1

/-!
## 쟁점 84도182-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s9] 원문: "이 사건 공소는 그 제기의 절차가 법률의 규정에 위반하여 무효인 때에 해당한다고 하여 공소를 기각한 제1심 판결을 유지하고 있는바 기록에 비추어 검토하여 보면 원심의 위 사실인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 사고는 중앙선을 침범함으로써 야기한 사고라 할 수 없다 하여" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s9] 원문: "공제조합에 가입된 사고차량의 운전자인 피고인" -/
  f2 : w.accusedDrove = true
  /-- [s9] 원문: "공제조합에 가입된 사고차량의 운전자인 피고인" -/
  f3 : ({ kind := .mutualAid } : Policy) ∈ w.policies

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 사고는 중앙선을 침범함으로써 야기한 사고라 할 수 없다" -/
  a1 : ¬ w.directCause .centerline

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  exact ha.a1 hm.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    policies := [{ kind := .mutualAid }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C84Do182
