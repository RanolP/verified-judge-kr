import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2011-07-28 선고 2011도3970 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2011-07-28_2011도3970.md` (sha256 `58fbce6660d8bd53…`).
문장 대장: `docs/traffic3/ledger/2011도3970.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2011Do3970

namespace I1

/-!
## 쟁점 2011도3970-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s11] 원문: "그러한 원심의 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "교통사고처리특례법 제3조 제2항 단서 제1호의 신호위반으로 인한 사고" -/
  f1 : w.raised = some [.clause .signal]
  /-- [s10] 원문: "적색등화에 우회전하다" -/
  f2 : w.ranRed = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 사고는 교통사고처리특례법 제3조 제2항 단서 제1호의 신호위반으로 인한 사고에 해당하지 아니한다고 판단하고" -/
  a1 : ¬ w.signalViolated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  cases hm.2.1 with
  | inl h => exact ha.a1 h
  | inr h => simp [hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2011Do3970
