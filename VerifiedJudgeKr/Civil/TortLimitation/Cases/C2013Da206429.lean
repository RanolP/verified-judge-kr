import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2013-09-26 선고 2013다206429 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2013-09-26_2013다206429.md` (sha256 `b07c94ad61994d86…`).
문장 대장: `docs/tort766/ledger/2013다206429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da206429

namespace I1

/-!
## 쟁점 2013다206429-1 — 보정용

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s20] 원문: "채권자가 권리를 행사하여야 하는 상당한 기간에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 진상규명결정 전까지 객관적 장애가 있었다는 원심 판단은 수긍했으나, 그로부터 3년 안이면 당연히 상당한 기간 안이라고 본 부분을 파기하고, 상당한 기간을 시효정지에 준하는 단기간으로 제한할지 3년 범위에서 연장할지(매우 특수한 사정이 있는지)를 심리하라며 환송했다(s18, s20). 시효 항변이 배척되는지는 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2012. 1. 10. 이 사건 소를 제기하였으므로" -/
  f1 : w.claimDate = some 20120110

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "군 의문사 진상조사위원회가 2009. 8. 21. 망인의 사망 원인에 관한 진상규명결정(이하 ‘이 사건 진상규명결정’이라 한다)을 함으로써 망인의 사망사고가 선임병들의 지속적인 가혹행위와 부대 지휘관들의 관리소홀 등의 불법행위로 인해 발생하였다는 사실이 밝혀진 점 등에 비추어 유족들인 원고(선정당사자)와 선정자들[이하 원고(선정당사자)와 선정자들을 ‘원고들’이라 한다]은 이 사건 진상규명결정 이전까지는 피고를 상대로 손해배상을 청구할 수 없는 객관적 장애가 있었다고 봄이 상당하다" -/
  a1 : w.barLiftedOn 20090821

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ d c, ReliefOn w d ∧ w.claimDate = some c ∧ addMonths d 6 < c ∧ c ≤ addYears d 3 := by
  exact ⟨20090821, 20120110, Or.inl ha.a1, hf.f1, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20120110
    barLiftedOn := fun d => d = 20090821 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2013Da206429
