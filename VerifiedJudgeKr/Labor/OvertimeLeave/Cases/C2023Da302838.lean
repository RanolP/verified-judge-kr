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

**미증명** (no_facts): 소정근로일수의 수치가 판결문에 없다. 근무일수 15일이 소정근로일수를 넘지 않는다는 것은 대법원의 판단으로만 있고, 그 구절을 전제로 두면 배제 사유가 없다는 규칙의 결론을 돌려 말하는 것이 되어 받지 않았다. 지급 대상이 근로자 전부라는 구절이 없어 일률성도 서지 않는다(지급 제외자만 적혀 있다). 기준급여의 일정 비율을 주기로 나누어 주는 상여금(소정근로의 대가)이라는 점과 새 법리의 적용은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s63] 원문: "통상임금의 750%를 격월, 설·추석, 하기휴가에 분할 지급하도록 정하였다" -/
  f1 : w.schedule = some .periodic
  /-- [s58] 원문: "이 사건 및 이 판결 선고 시점에 이 판결이 변경하는 법리가 재판의 전제가 되어 통상임금 해당 여부가 다투어져 법원에 계속 중인 병행사건에는 구체적 사건의 권리구제를 목적으로 하는 사법의 본질상 새로운 법리를 소급 적용하여야 한다" -/
  f2 : w.parallel = some true
  /-- [s65] 원문: "15일 미만 근무한 자’를 상여금 지급대상에서 제외하도록 정하였다" -/
  f3 : w.condDays = some 15
  /-- [s63] 원문: "통상임금의 750%를 격월, 설·추석, 하기휴가에 분할 지급하도록" -/
  f6 : w.basePayShare = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : RegularBonus w ∧ NewDoctrine w := by
  exact ⟨⟨hf.f6, hf.f1⟩, Or.inr hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    parallel := some true
    condDays := some 15
    basePayShare := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2023Da302838
