import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1991-11-12 선고 91다14826 (임금)

원문: precedent-kr `민사/대법원/대법원_1991-11-12_91다14826.md` (sha256 `6c899c3a9cfbb1d2…`).
문장 대장: `docs/overt56/ledger/91다14826.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C91Da14826

namespace I1

/-!
## 쟁점 91다14826-1 — hold-out(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(제60조 제1항)이 생기지 않았다
[s11] 원문: "퇴직하던 해의 1년 미만의 근무기간에 대하여 다시 월할로 연차휴가를 할 권리가 당연히 발생한다고 할 수는 없다"

**미증명** (other): 순환: 남는 요건은 휴가권이 생기는 때를 앞당겨 정한 것이 없다는 점(earlierAccrual)이다. 판결문에 취업연도의 연차휴가를 월할로 산정했다는 표기가 있어(s11) "표기 없음"으로 둘 수 없고, 그 산정이 퇴직하던 해에도 미치는지가 바로 다툰 점이어서 미치지 않는다는 법원의 답을 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "일률적으로 매년 1.1.부터 12.31.까지 각 1년 간을 기준으로 하여 연차휴가일수를 산정하여 왔다" -/
  f1 : w.yearEnd = some 19881231
  /-- [s12] 원문: "1988.10.4. 퇴직하기 전해인 1987년도" -/
  f2 : w.endDate = some 19881004
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.outlasted = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EndedByYearEnd w := by
  exact Or.inr ⟨by simp [hf.f3], _, _, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yearEnd := some 19881231
    endDate := some 19881004 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91다14826-2 — hold-out(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s12] 원문: "1987년도에 개근하여 받을 것으로 확정된 연차유급휴가를 사용하지 아니함으로써 발생한 연차휴가근로수당"

**미증명** (rule_gap): 주된 다툼인 평균임금 산입 여부는 이 영역의 규칙에 없다. 수당 발생 자체(LeavePay)도 적용 법의 판(leaveLaw)을 말하는 구절이 없어 끝까지 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1987년도에 개근하여" -/
  f1 : w.attendedAtLeast = some 100
  /-- [s12] 원문: "퇴직하기 전해인 1987년도" -/
  f2 : w.yearEnd = some 19871231
  /-- [s12] 원문: "1988.10.4. 퇴직하기 전해" -/
  f3 : w.endDate = some 19881004
  /-- [s12] 원문: "연차유급휴가를 사용하지 아니함으로써" -/
  f4 : w.unused = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.outlasted = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : RelationAfter w ∧ w.unused = some true := by
  exact ⟨Or.inr ⟨by simp [hf.f5], _, _, hf.f2, hf.f3, by decide⟩, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    attendedAtLeast := some 100
    yearEnd := some 19871231
    endDate := some 19881004
    unused := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C91Da14826
