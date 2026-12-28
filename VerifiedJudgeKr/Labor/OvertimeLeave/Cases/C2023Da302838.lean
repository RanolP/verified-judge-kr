import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2024-12-19 선고 2023다302838 (임금[일정 근무일수를 충족하여야만 지급하는 조건이 부가된 정기상여금의 통상임금 해당 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2024-12-19_2023다302838.md` (sha256 `5fa97ea11e5285b9…`).
문장 대장: `docs/overt56/ledger/2023다302838.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2023Da302838

namespace I1

/-!
## 쟁점 2023다302838-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s68] 원문: "근무일수 조건에도 불구하고 소정근로의 대가로서 정기적, 일률적으로 지급하기로 정한 통상임금에 해당한다"

**미증명** (other): 순환: 소정근로의 대가인지(통상임금인지)가 이 쟁점의 다툼이고, 소정근로 대가성을 말하는 구절은 통상임금에 해당한다는 결론 문장뿐이다. 그 구절에서 forWork를 받으면 결론을 전제로 두는 것이 되어 받지 않았다. 지급 대상이 근로자 전부라는 것을 인정한 구절도 없어 일률성을 옮기지 않았다. 정기성, 근무일수 조건이 소정근로일수를 넘지 않는다는 점, 새 법리의 적용은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s63] 원문: "통상임금의 750%를 격월, 설·추석, 하기휴가에 분할 지급하도록 정하였다" -/
  f1 : w.schedule = some .periodic
  /-- [s58] 원문: "이 사건 및 이 판결 선고 시점에 이 판결이 변경하는 법리가 재판의 전제가 되어 통상임금 해당 여부가 다투어져 법원에 계속 중인 병행사건에는 구체적 사건의 권리구제를 목적으로 하는 사법의 본질상 새로운 법리를 소급 적용하여야 한다" -/
  f2 : w.parallel = some true
  /-- [s65] 원문: "15일 미만 근무한 자’를 상여금 지급대상에서 제외하도록 정하였다" -/
  f3 : w.condDays = some 15

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s66] 원문: "이 사건 상여금이 요구하는 근무일수 15일은 각 기준기간에 해당하는 소정근로일수에 미치지 아니하므로" -/
  a1 : ∀ s, w.schedDays = some s → 15 < s

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Regular w ∧ ¬ OverSchedDays w ∧ NewDoctrine w := by
  refine ⟨hf.f1, ?_, Or.inr hf.f2⟩
  rintro ⟨c, s, hc, hs, hlt⟩
  have h := ha.a1 s hs
  rw [hf.f3] at hc; cases hc; omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    parallel := some true
    condDays := some 15
    schedDays := some 40 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2023Da302838
