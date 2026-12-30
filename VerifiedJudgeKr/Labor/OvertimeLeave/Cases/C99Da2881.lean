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

**미증명** (other): 순환: 업무가 감시적 근로(watchWork)에 해당한다는 것은 이 쟁점의 핵심 평가다. 대법원은 원고가 한 다른 일까지 살펴 감시적 근로에 해당한다고 판단했다(s13, s14). 동의·효력기간만이 다툼이었다고 볼 구절이 없다. 이를 뒷받침하는 업무 사실(순찰·대기 시간 등)을 담는 원자 필드가 없어 핵심 평가 하나를 그대로 받아야 한다. 인가를 받은 사실은 있으나 approval은 그 효력까지 말하고, 효력은 다툰 점이어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1996. 3. 20. 퇴사할 때까지 당초의 근로계약과는 다르게 매일 18:00경부터 다음날 08:00까지 야간경비원으로 근무하게 되었고" -/
  f2 : w.workLast = some 19960320

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workLast := some 19960320 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C99Da2881
