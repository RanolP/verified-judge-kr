import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1996-12-23 선고 96다39042 (임금등)

원문: precedent-kr `민사/대법원/대법원_1996-12-23_96다39042.md` (sha256 `dcfed029ef0fb891…`).
문장 대장: `docs/overt56/ledger/96다39042.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C96Da39042

namespace I1

/-!
## 쟁점 96다39042-1 — hold-out(사후 검증)

법원의 결론: 근로시간·휴게·휴일 규정의 적용에서 제외된다
[s9] 원문: "노동부장관으로부터 근로시간 등에 관한 법 규정의 적용 제외에 관한 인가를 받은 이상 피고 공사는 원고들에게 법 규정에 따른 시간외수당과 휴일근로수당을 지급할 의무가 없다"

**미증명** (other): 순환: 이 사건 업무가 감시적 근로(watchWork)에 해당한다는 것은 대법원이 이 쟁점에서 직접 판단한 핵심 평가이고, 이를 뒷받침하는 업무 사실(순찰·대기 시간 등)을 담는 원자 필드가 없다. 그 평가를 전제로 받으면 결론을 그대로 받는 것이 된다. 인가를 받았으므로 감시적 근로이기만 하면 적용이 제외된다는 부분은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "노동부장관으로부터 근로기준법 중 근로시간 및 휴일과 휴게에 관한 규정의 적용 배제에 대한 인가를 받아 이를 갱신하여 온 사실" -/
  f1 : w.approval = some true
  /-- [s9] 원문: "1995. 10. 8.까지 1일 24시간 격일제 근무(09:00부터 다음날 09:00까지 24시간 근무하고 그 다음 24시간 비번이 되는 방식)를 하였으며" -/
  f2 : w.workLast = some 19951008

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.watchWork → Exempt63 w := by
  exact fun h => Or.inr (Or.inr (Or.inl ⟨h, hf.f1⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approval := some true
    workLast := some 19951008 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C96Da39042
