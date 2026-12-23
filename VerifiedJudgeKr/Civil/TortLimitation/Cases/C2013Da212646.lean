import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-12-26 선고 2013다212646 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-12-26_2013다212646.md` (sha256 `254d2d152e7ffe47…`).
문장 대장: `docs/tort766/ledger/2013다212646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da212646

namespace I1

/-!
## 쟁점 2013다212646-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s17] 원문: "채권자가 권리를 행사하여야 하는 상당한 기간에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 진상규명결정이 있을 때까지 객관적 장애가 있었다고 보면서도, 그로부터 3년 안이면 당연히 상당한 기간 안이라고 본 원심을 파기하고, 상당한 기간을 시효정지에 준하는 단기간으로 제한할지 3년 범위에서 연장할지(매우 특수한 사정이 있는지)를 심리하라며 환송했다(s15, s17). 시효 항변이 배척되는지는 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "2012. 10. 19. 이 사건 소를 제기하였으므로" -/
  f1 : w.claimDate = some 20121019

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 진상규명결정이 있을 때까지 원고들이 피고를 상대로 이 사건 손해배상청구를 할 수 없는 객관적 장애가 있었다고 봄이 상당하나" -/
  a1 : w.barLiftedOn 20091021

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ d c, ReliefOn w d ∧ w.claimDate = some c ∧ addMonths d 6 < c ∧ c ≤ addYears d 3 := by
  exact ⟨20091021, 20121019, Or.inl ha.a1, hf.f1, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20121019
    barLiftedOn := fun d => d = 20091021 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da212646
