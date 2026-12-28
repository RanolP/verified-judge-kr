import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2017-10-12 선고 2017도10368 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2017-10-12_2017도10368.md` (sha256 `73e7377f3468e87e…`).
문장 대장: `docs/jeop326/ledger/2017도10368.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2017Do10368

namespace I1

/-!
## 쟁점 2017도10368-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s9] 원문: "위와 같은 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "검사가 정식재판을 청구한 즉결심판 사건에 대하여 법원에 사건기록과 증거물을 그대로 송부하지 아니하고" -/
  f1 : w.earlierPending = some true
  /-- [s8] 원문: "즉결심판이 청구된 위반 내용과 동일성 있는 범죄사실에 대하여 약식명령을 청구하였다" -/
  f2 : w.sameIndictment = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.laterCoversAll = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "즉결심판이 청구된 위반 내용과 동일성 있는 범죄사실에 대하여" -/
  a1 : w.relation = some .sameFact

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Dismiss327 w := by
  exact dismiss_of_double w ⟨hf.f1, by simp [hf.f2], by simp [hf.f3], Or.inl ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    earlierPending := some true
    sameIndictment := some false
    relation := some .sameFact
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2017Do10368
