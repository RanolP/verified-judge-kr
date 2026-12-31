import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1989-02-28 선고 88다카2974 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1989-02-28_88다카2974.md` (sha256 `4115b2b31de7c27c…`).
문장 대장: `docs/overt56/ledger/88다카2974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C88DaKa2974

namespace I1

/-!
## 쟁점 88다카2974-1 — hold-out(사후 검증)

법원의 결론: 연장근로 가산임금을 지급할 의무가 없다
[s18] 원문: "시간외근무(평일의 법내잔업시간을 포함한다)나 휴일근무에 대하여 원판시와 같은 통상임금의 근무수당을 지급받을 수는 없다 할 것이다."

**미증명** (rule_gap): 적용 제외는 원심도 인정했고, 대법원이 원심을 뒤집은 점은 적용 제외자에게 가산금뿐 아니라 통상임금 상당의 수당도 줄 의무가 없다는 것이다. 그 법리가 규칙에 없다. 관리·감독자로서 제63조(당시 제49조)의 적용에서 제외된다는 데까지만 부분 증명했다. 근거 문장(s16~s18)이 이 사건 원고들에 대한 적용 문장이고, 이를 일반 법리로 말한 다른 판결을 찾지 못해 규칙으로 만들지 않았다(2009다51158은 사안이 다르다고만 했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1982.3.27.부터 같은해 12.14.까지 정규근무시작 시간보다1시간 또는 30분씩 일찍 출근하여 근무하였고" -/
  f1 : w.workFirst = some 19820327
  /-- [s11] 원문: "1982.3.27.부터 같은해 12.14.까지 정규근무시작 시간보다1시간 또는 30분씩 일찍 출근하여 근무하였고" -/
  f2 : w.workLast = some 19821214

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "기업경영자와 일체를 이루는 입장에 있고" -/
  a1 : w.unityWithManagement
  /-- [s17] 원문: "자기의 근무시간에 대한 자유재량권을 가지고 있음으로써" -/
  a2 : w.hoursDiscretion

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : SupervisorExempt w := by
  exact ⟨ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workFirst := some 19820327
    workLast := some 19821214
    unityWithManagement := True
    hoursDiscretion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 88다카2974-2 — hold-out(사후 검증)

법원의 결론: 근로시간·휴게·휴일 규정의 적용에서 제외되지 않는다
[s21] 원문: "소속지점장의 지휘, 감독을 받았으므로 감독, 관리자의 지위에 있는 자라고 할 수 없다고 판시하고 있는바, 기록에 비추어 살펴보면 원심인정은 수긍이 가고"

**미증명** (other): 순환: 다툼이 관리·감독자 해당 여부이고, 판결문에는 감독·관리자의 지위에 있다고 할 수 없다는 결론만 있다. 그 근거인 3급 직원이라는 직급과 소속지점장의 지휘·감독을 받은 사실은 담을 원자 필드가 없다.
-/

end I2

end VJK.Labor.OvertimeLeave.Cases.C88DaKa2974
