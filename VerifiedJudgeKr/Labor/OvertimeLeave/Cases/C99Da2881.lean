import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1999-05-28 선고 99다2881 (노임등)

원문: precedent-kr `민사/대법원/대법원_1999-05-28_99다2881.md` (sha256 `aa77894071af744a…`).
문장 대장: `docs/overt56/ledger/99다2881.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C99Da2881

namespace I1

/-!
## 쟁점 99다2881-1 — hold-out(사후 검증)

법원의 결론: 근로시간·휴게·휴일 규정의 적용에서 제외된다
[s14] 원문: "노동위원회로부터 근로시간 등에 관한 법 규정의 적용 제외에 관한 승인을 받은 이상 피고 회사는 원고에게 법 규정에 따른 시간외수당과 휴일근로수당을 지급할 의무가 없다"

**미증명** (other): 순환: 이 사건 업무가 감시적 근로(watchWork)에 해당한다는 것은 대법원이 이 쟁점에서 직접 판단한 핵심 평가이고, 이를 뒷받침하는 업무 사실(순찰·대기 시간 등)을 담는 원자 필드가 없다. 그 평가를 전제로 받으면 결론을 그대로 받는 것이 된다. 승인을 받았으므로 감시적 근로이기만 하면 적용이 제외된다는 부분은 증명했다. 승인의 효력기간에 관한 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1993. 9. 7. 야간 경비직 1명에 대하여 경기도지방노동위원회로부터 야간근로수당을 지급하는 것을 조건으로 구 근로기준법(1997. 3. 13. 법률 제5309호로 제정되기 전의 것, 이하 구 근로기준법이라고 쓴다) 제49조 제3호 소정의 적용제외승인을 받은 사실" -/
  f1 : w.approval = some true
  /-- [s9] 원문: "1996. 3. 20. 퇴사할 때까지 당초의 근로계약과는 다르게 매일 18:00경부터 다음날 08:00까지 야간경비원으로 근무하게 되었고" -/
  f2 : w.workLast = some 19960320

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.watchWork → Exempt63 w := by
  exact fun h => Or.inr (Or.inr (Or.inl ⟨h, hf.f1⟩))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    approval := some true
    workLast := some 19960320 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C99Da2881
