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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s65] 원문: "근무 제외 날짜는 국가공휴일과 일요일 및 학원개원기념일이다" -/
  f1 : w.dayKind = some .agreedHoliday
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.substituteBasis = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Holiday w := by
  exact ⟨Or.inr hf.f1, by simp [Substituted, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayKind := some .agreedHoliday }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018다239110-2 — 검증용(사후 검증)

법원의 결론: 연차휴가권(또는 수당 청구권)이 생겼다
[s37] 원문: "피고가 원고들에게 지급할 연차휴가수당은 통상임금을 기초로 산정하여야 한다"

**미증명** (rule_gap): 연차휴가수당의 산정 기초(취업규칙 등에 정함이 없으면 통상임금, s34·s35)를 정하는 규칙이 없다. 산정 기준을 정하지 않았다는 사실(s36)을 담는 필드도 없다.
-/

end I2

end VJK.Labor.OvertimeLeave.Cases.C2018Da239110
