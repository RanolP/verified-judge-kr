import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2021-10-14 선고 2021다227100 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2021-10-14_2021다227100.md` (sha256 `f3bdf9df99e0d816…`).
문장 대장: `docs/overt56/ledger/2021다227100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2021Da227100

namespace I1

/-!
## 쟁점 2021다227100-1 — 검증용(사후 검증)

법원의 결론: 입사 후 2년까지 줄 수 있는 연차휴가의 최대 일수를 정했다
[s23] 원문: "1년 기간제 근로계약을 체결한 근로자에게는 최대 11일의 연차휴가가 부여된다고 보아야 한다"

**미증명** (no_facts): 상시 근로자 수가 판결문에 없다. 제11조에 따라 상시 5명 이상이어야 이 규정이 적용되는데, 규칙이 인원수를 모를 때 5명 이상으로 보던 것을 고치면서 결론이 서지 않게 되어 내렸다. 단시간근로자나 주 15시간 미만인 근로자가 아니라는 사실도 없다. 5명 이상이고 그런 근로자가 아니라면 최대 11일이라는 조건부로만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "근로기준법 제60조 제1항이 규정한 연차휴가를 사용할 권리" -/
  f1 : w.leaveLaw = some .act6974
  /-- [s10] 원문: "2017. 8. 1.부터 2018. 7. 31.까지 1년간" -/
  f2 : w.yearNo = some 1
  /-- [s10] 원문: "2017. 8. 1.부터 2018. 7. 31.까지 1년간" -/
  f3 : w.yearEnd = some 20180731
  /-- [s29] 원문: "마지막 근로일인 2018. 7. 31." -/
  f4 : w.endDate = some 20180731
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.outlasted = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.earlierAccrual = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w → w.under15 = some false → w.partTime = some false → MaxFirstLeave w 11 := by
  exact fun hc hu hp => ⟨hc, hu, hp, hf.f1, hf.f2, by simp [hf.f7], Or.inl ⟨Or.inr ⟨by simp [hf.f6], _, hf.f3, hf.f4⟩, rfl⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leaveLaw := some .act6974
    yearNo := some 1
    yearEnd := some 20180731
    endDate := some 20180731 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2021Da227100
