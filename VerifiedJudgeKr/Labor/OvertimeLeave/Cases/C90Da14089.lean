import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1991-05-14 선고 90다14089 (임금)

원문: precedent-kr `민사/대법원/대법원_1991-05-14_90다14089.md` (sha256 `b8ee3f70b930fee8…`).
문장 대장: `docs/overt56/ledger/90다14089.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C90Da14089

namespace I1

/-!
## 쟁점 90다14089-1 — hold-out(사후 검증)

법원의 결론: 휴일근로 가산임금을 지급해야 한다
[s11] 원문: "단체협약이나 취업규칙에 의하여 휴일로 정하여진 법정공휴일 등의 근로도 가리키는 것이라고 보는 것이 상당하다"

**미증명** (no_facts): 제63조(당시 제49조)의 적용 제외가 아니라는 사실이 판결문에 없다. 원고가 보일러공이라는 구절(s7)은 있으나 감시·단속적 근로가 아니라거나 인가가 없었다는 구절은 없다. 규칙이 적용 제외를 보도록 고치면서 결론이 서지 않게 되어 내렸다. 적용 제외가 아니라면 휴일근로 가산임금을 지급해야 한다는 조건부로만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "(단체협약에 유급휴일로 정하여진 것 중 주휴일 이외의 휴일)에 근로를 한 사실" -/
  f1 : w.dayKind = some .agreedHoliday
  /-- [s7] 원문: "1986.6.부터 1988.6.까지 사이에" -/
  f2 : w.workFirst = some 19860601
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.headcount = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.substituteBasis = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NotExempt63 w → HolidayPremium w := by
  intro hn
  refine ⟨?_, hn, ⟨Or.inr (Or.inr (Or.inl hf.f1)), ?_⟩, ?_⟩
  · intro n h; rw [hf.f3] at h; cases h
  · simp [Substituted, hf.f1, hf.f4]
  · intro d h; rw [hf.f2] at h; cases h; decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workFirst := some 19860601
    dayKind := some .agreedHoliday }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C90Da14089
