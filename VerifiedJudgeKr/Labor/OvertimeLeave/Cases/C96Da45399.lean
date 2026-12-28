import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1997-07-11 선고 96다45399 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_1997-07-11_96다45399.md` (sha256 `a57109814ca5d240…`).
문장 대장: `docs/overt56/ledger/96다45399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C96Da45399

namespace I1

/-!
## 쟁점 96다45399-1 — hold-out(사후 검증)

법원의 결론: 근로시간·휴게·휴일 규정의 적용에서 제외된다
[s13] 원문: "시간외 근로수당과 휴일 근로수당을 지급할 의무가 있다고 할 수 없고, 따라서 위 원고들의 시간외 근로수당 청구와 휴일 근로수당 청구는 이유가 없다."

**미증명** (no_facts): 대법원이 청원경찰의 업무가 감시적 또는 단속적 근로라고 스스로 판단한 구절이 없다. '감시 또는 단속적 근로에 해당한다고 하여' 인가를 받았다는 구절은 피고 공사가 인가를 받은 사유일 뿐이다. 인가를 받았으므로 감시·단속적 근로이기만 하면 적용이 제외된다는 부분은 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "노동부장관으로부터 법의 근로시간과 휴일 및 휴게에 관한 규정의 적용배제에 대한 인가를 받아 이를 갱신하여 온 사실" -/
  f1 : w.approval = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.watchWork → Exempt63 w := by
  exact fun h => Or.inr (Or.inr (Or.inl ⟨h, hf.f1⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approval := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C96Da45399
