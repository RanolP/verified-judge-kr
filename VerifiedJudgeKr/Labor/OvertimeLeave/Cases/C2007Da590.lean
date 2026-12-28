import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2008-11-13 선고 2007다590 (임금)

원문: precedent-kr `민사/대법원/대법원_2008-11-13_2007다590.md` (sha256 `b929ad53f62b6dcb…`).
문장 대장: `docs/overt56/ledger/2007다590.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2007Da590

namespace I1

/-!
## 쟁점 2007다590-1 — 보정용

법원의 결론: 휴일근로 가산임금을 지급할 의무가 없다
[s11] 원문: "결국 적법한 휴일대체로 인정할 수 있는 모든 요건을 갖추었다고 할 것이다"

**미증명** (vocab_gap): 규칙의 substituteNotice는 "사용자가 미리 바꿀 휴일을 특정해 근로자에게 알렸다"는 사실이다. 판결문의 사실은 근로자가 대신 쉴 날을 스스로 정해 스케줄표에 표시했다는 것(일부는 스케줄표 작성 뒤 따로 정함, s7)이고 사용자가 알렸다는 구절은 없다. "모든 요건을 갖추었다"는 문장은 다툼의 결론이라 전제로 받지 않는다. 근거규정이 있다는 점까지 옮기고 고지가 있으면 휴일근로수당 의무가 없다는 것만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "단체협약에 휴일대체에 관한 근거규정을 두고 있고" -/
  f1 : w.substituteBasis = some true
  /-- [s7] 원문: "단체협약상 공휴일로 정해진 날에도 일정수의 근로자가 근로할 수밖에 없었던 것" -/
  f2 : w.dayKind = some .agreedHoliday

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.substituteNotice = some true → ¬ HolidayPremium w := by
  intro h
  exact not_holidayPremium_of_substituted w ⟨hf.f1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    substituteBasis := some true
    dayKind := some .agreedHoliday }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2007Da590
