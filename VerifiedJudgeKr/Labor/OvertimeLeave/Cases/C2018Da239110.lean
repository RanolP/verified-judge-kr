import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2019-10-18 선고 2018다239110 (퇴직금등청구의소)

원문: precedent-kr `민사/대법원/대법원_2019-10-18_2018다239110.md` (sha256 `81072168f6592f96…`).
문장 대장: `docs/overt56/ledger/2018다239110.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2018Da239110

namespace I1

/-!
## 쟁점 2018다239110-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s69] 원문: "공휴일을 대체휴가일로 정할 수 없고, 그 결과 원고들이 공휴일에 휴무하였다고 하여 이를 연차휴가 사용으로 평가할 수 없다"

**미증명** (rule_gap): 연차휴가일을 갈음해 근로일에 쉬게 하는 제62조와, 휴일은 대체휴가일로 정할 수 없다는 법리(s58)가 규칙에 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2018다239110-2 — 검증용(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s37] 원문: "피고가 원고들에게 지급할 연차휴가수당은 통상임금을 기초로 산정하여야 한다"

이 판결이 스스로 세운 법리로 증명함: leave_pay_on_ordinary
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "취업규칙 등에서 원고들에게 지급할 연차휴가수당의 산정 기준을 정하지 않았음" -/
  f1 : w.leaveBasisSet = some false

theorem holding (w : World) (hf : Findings w) : LeavePayOnOrdinary w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leaveBasisSet := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C2018Da239110
