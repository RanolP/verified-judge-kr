import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2020-02-27 선고 2019다279283 (퇴직금등청구의소)

원문: precedent-kr `민사/대법원/대법원_2020-02-27_2019다279283.md` (sha256 `d2ba860791266a44…`).
문장 대장: `docs/overt56/ledger/2019다279283.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2019Da279283

namespace I1

/-!
## 쟁점 2019다279283-1 — 검증용(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s30] 원문: "피고는 원고에게 연차휴가수당을 지급할 의무가 있다"

**미증명** (no_facts): 휴가권 발생(LeaveAccrued)에 필요한 출근율을 말하는 구절이 없다. 판결은 연차휴가 21일이 있었다는 것을 전제로 하고 출근일수나 비율을 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "미사용 연차휴가 중 10일" -/
  f1 : w.unused = some true
  /-- [s24] 원문: "2016년도 연차휴가 사용 기간의 말일인 2016. 12. 31." -/
  f2 : w.lapsed = some true
  /-- [s32] 원문: "피고가 휴가 사용 가능 기간이 끝나기 2개월 전까지 휴가의 사용 시기를 정하여 원고에게 서면으로 통보하였다는 사정이 보이지 아니한다" -/
  f3 : w.promoted61 = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.unused = some true ∧ w.lapsed = some true ∧ w.promoted61 ≠ some true := by
  exact ⟨hf.f1, hf.f2, by simp [hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unused := some true
    lapsed := some true
    promoted61 := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019다279283-2 — 검증용(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s29] 원문: "나머지 지정된 날짜에 대하여 휴가를 사용하지 않은 것이 원고의 자발적인 의사에 따른 것이었다고도 볼 수 없어"

**미증명** (no_facts): 휴가권 발생(LeaveAccrued)에 필요한 출근율을 말하는 구절이 없다. 또 지정한 휴가일의 근로를 사용자가 받아들였다는 판단(acceptedOnLeaveDay, s33·s34)은 이 쟁점에서 다툰 바로 그 점이어서, 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "나머지 10일에는 정상적으로 출근하여 근로를 제공하였으며" -/
  f1 : w.unused = some true
  /-- [s24] 원문: "2016년도 연차휴가 사용 기간의 말일인 2016. 12. 31." -/
  f2 : w.lapsed = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unused := some true
    lapsed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2019다279283-3 — 검증용(사후 검증)

법원의 결론: 연장근로 가산임금을 지급해야 한다
[s38] 원문: "피고는 원고에게 49,653,103원 상당의 연장·휴일근로 수당을 지급할 의무가 있다"

**미증명** (no_facts): 하루나 1주의 실근로시간이 판결문에 없다. "매일 2시간 30분씩 연장근로"는 이미 연장근로라고 평가한 말이어서 여기에 8시간을 더해 실근로시간을 만들지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "2014. 9. 25.부터 2016. 12. 31.까지 동안" -/
  f1 : w.workFirst = some 20140925 ∧ w.workLast = some 20161231

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    workFirst := some 20140925
    workLast := some 20161231 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2019Da279283
