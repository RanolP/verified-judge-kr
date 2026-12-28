import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1992-04-10 선고 92누404 (부당해고구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-04-10_92누404.md` (sha256 `3e1237fc095b676e…`).
문장 대장: `docs/overt56/ledger/92누404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C92Nu404

namespace I1

/-!
## 쟁점 92누404-1 — hold-out(사후 검증)

법원의 결론: 청구한 시기에 휴가를 주어야 한다
[s17] 원문: "그 나머지 14일 간은 연차휴가권을 행사한 것이어서 출근하지 아니한 것이라고 볼 것이지"

**미증명** (vocab_gap): 법원은 회사가 시기변경권을 행사했다고 볼 자료가 없다는 사실에서 결론을 냈다(s17). 규칙 MustGrant는 막대한 지장이 없을 것(¬ hindrance)을 요구하는데 판결은 지장의 유무를 말하지 않았고, 시기변경권을 행사하지 않았다는 사실을 담는 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "전화상으로 결근통보를 하면서 치료기간 중에 계속하여 연차휴가처리를 하여 달라고 부탁하였고" -/
  f1 : w.requested = some true
  /-- [s17] 원문: "1990.4.13. 당시 참가인이 갖는 연차휴가일수는 17일인 사실" -/
  f2 : w.leaveHeld = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.headcount = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ w.leaveHeld = some true ∧ w.requested = some true := by
  exact ⟨by simp [Covered, hf.f3], hf.f2, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    requested := some true
    leaveHeld := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C92Nu404
