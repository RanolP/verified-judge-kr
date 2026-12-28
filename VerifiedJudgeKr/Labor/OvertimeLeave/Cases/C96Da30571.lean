import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1996-11-22 선고 96다30571 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_1996-11-22_96다30571.md` (sha256 `89255ee2e4c54171…`).
문장 대장: `docs/overt56/ledger/96다30571.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C96Da30571

namespace I1

/-!
## 쟁점 96다30571-1 — hold-out(사후 검증)

법원의 결론: 근로시간·휴게·휴일 규정의 적용에서 제외된다
[s9] 원문: "이에 대하여는 근로기준법 또는 위 취업규칙의 연장 및 휴일근로에 관한 규정들을 적용할 수 없다 할 것이므로"

**미증명** (other): 순환: 이 사건 업무가 감시적 근로(watchWork)에 해당한다는 것은 대법원이 이 쟁점에서 직접 판단한 핵심 평가이고, 이를 뒷받침하는 업무 사실(순찰·대기 시간 등)을 담는 원자 필드가 없다. 그 평가를 전제로 받으면 결론을 그대로 받는 것이 된다. 인가를 받았으므로 감시적 근로이기만 하면 적용이 제외된다는 부분은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 입사한 1979. 3. 15. 이후에도 원고를 포함한 격일제 근무자에 대하여 위 적용제외의 인가를 받는 등으로 매년 갱신하여 인가를 받은 사실(1988. 이후에는 종전 인가의 효력이 유지됨으로 인하여 인가의 갱신을 받지 아니하였다.)" -/
  f1 : w.approval = some true
  /-- [s8] 원문: "원고는 1979. 3. 15. 피고 공사에 일반직인 보안직 사원으로 입사하여 근무하다가 1991. 12. 31. 퇴직한 사실" -/
  f2 : w.workFirst = some 19790315
  /-- [s8] 원문: "원고는 1979. 3. 15. 피고 공사에 일반직인 보안직 사원으로 입사하여 근무하다가 1991. 12. 31. 퇴직한 사실" -/
  f3 : w.workLast = some 19911231

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.watchWork → Exempt63 w := by
  exact fun h => Or.inr (Or.inr (Or.inl ⟨h, hf.f1⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approval := some true
    workFirst := some 19790315
    workLast := some 19911231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C96Da30571
