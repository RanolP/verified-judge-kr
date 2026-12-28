import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2022-09-07 선고 2022다245419 (연차수당지급)

원문: precedent-kr `민사/대법원/대법원_2022-09-07_2022다245419.md` (sha256 `e307de3bb3e43120…`).
문장 대장: `docs/overt56/ledger/2022다245419.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2022Da245419

namespace I1

/-!
## 쟁점 2022다245419-1 — 검증용(사후 검증)

법원의 결론: 입사 후 2년까지 줄 수 있는 연차휴가의 최대 일수를 정했다
[s20] 원문: "경비원 소외 6은 1년간의 근로를 마친 다음 날인 2019. 9. 18. 근로기준법 제60조 제1항에 따라 15일의 연차휴가를 사용할 권리가 추가로 발생하였음에도"

이 판결이 스스로 세운 법리로 증명함: first_two_years
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "근로기준법 제60조 제2항에 따라 11일의 연차휴가를 사용할 권리가 부여된다고" -/
  f1 : w.leaveLaw = some .act6974
  /-- [s19] 원문: "근로기간 2018. 9. 18.부터 2019. 9. 17.까지" -/
  f2 : w.yearNo = some 1
  /-- [s19] 원문: "근로기간 2018. 9. 18.부터 2019. 9. 17.까지" -/
  f3 : w.yearEnd = some 20190917
  /-- [s16] 원문: "근로기간이 약 1년 3개월인 경비원 소외 6" -/
  f4 : w.outlasted = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.headcount = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.earlierAccrual = none

theorem holding (w : World) (hf : Findings w) : MaxFirstLeave w 26 := by
  refine ⟨by simp [Covered, hf.f5], hf.f1, hf.f2, by simp [hf.f6], Or.inr ⟨Or.inl hf.f4, _, hf.f3, Or.inl ⟨by decide, rfl⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leaveLaw := some .act6974
    yearNo := some 1
    yearEnd := some 20190917
    outlasted := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2022다245419-2 — 검증용(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(제60조 제1항)이 생기지 않았다
[s15] 원문: "2019년도 근로제공에 따라 근로기준법 제60조 제1항에서 정한 연차휴가가 발생하지 않았으므로, 이에 관한 연차휴가수당을 청구할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2019년도 근로제공에 따라" -/
  f1 : w.yearEnd = some 20191231
  /-- [s15] 원문: "2019. 12. 31. 퇴직한 이상" -/
  f2 : w.endDate = some 20191231
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.outlasted = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.earlierAccrual = none

theorem holding (w : World) (hf : Findings w) : ¬ LeaveAccrued w := by
  exact not_accrued_of_ended w (Or.inr ⟨by simp [hf.f3], _, _, hf.f1, hf.f2, by decide⟩) (by simp [hf.f4])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yearEnd := some 20191231
    endDate := some 20191231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2022다245419-3 — 검증용(사후 검증)

법원의 결론: 입사 후 2년까지 줄 수 있는 연차휴가의 최대 일수를 정했다
[s17] 원문: "1년 기간제 근로자인 경비원 소외 1은 근로기준법 제60조 제2항에 따른 11일의 연차휴가가 발생하였고"

**미증명** (no_facts): 소외 1의 근로 첫날과 마지막 날을 적은 구절이 없다. 날짜 없이 근로관계가 1년이 지난 뒤 이어지지 않았다고 인정한 구절도 없다. 1년 기간제라는 말은 계약의 기간이고 근로관계가 그때 끝났다는 인정이 아니어서 outlasted = some false로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "근로기준법 제60조 제2항에 따른 11일" -/
  f1 : w.leaveLaw = some .act6974
  /-- [s17] 원문: "1년 기간제 근로자인 경비원 소외 1" -/
  f2 : w.yearNo = some 1
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.headcount = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.earlierAccrual = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leaveLaw := some .act6974
    yearNo := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.OvertimeLeave.Cases.C2022Da245419
