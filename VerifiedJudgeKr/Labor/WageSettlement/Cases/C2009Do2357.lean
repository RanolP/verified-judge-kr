import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2011-05-26 선고 2009도2357 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2011-05-26_2009도2357.md` (sha256 `2144e2b3e54dd575…`).
문장 대장: `docs/wage36/ledger/2009도2357.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2009Do2357

namespace I1

/-!
## 쟁점 2009도2357-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s11] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 7. 27. 법률 제8561호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  f2 : w.endKind = some .retire
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  f3 : w.endDate = some 20070822

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "피고인에게 공소외인에 대한 퇴직금 지급의무가 있다고 판단하였다" -/
  a1 : w.owed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Terminated w := by
  have _ := hf.f1
  have _ := hf.f3
  have _ := ha.a1
  simp [Terminated, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20070822
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009도2357-2 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s14] 원문: "근로기준법 제36조의 ‘일체의 금품’에 포함된다고 본 것은 정당하고"

**미증명** (no_facts): 법원은 연말정산 환급금이 제36조의 금품에 해당한다는 점(owed)과 부당이득반환채권 주장의 배척만 판단했다. 그 판단은 평가 전제 owed 하나로 옮겨지는데 이를 그대로 목표로 삼을 수 없고(허용 목표에 없음), Offense w에 필요한 근로자성, 피고인의 사용자 지위, 환급금을 14일 이내에 지급하지 않았다는 인정사실 구절이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 7. 27. 법률 제8561호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  f2 : w.endKind = some .retire
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  f3 : w.endDate = some 20070822

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "연말정산 환급금이 근로자에게 귀속되어야 하는 금품으로서 근로기준법 제36조의 ‘일체의 금품’에 포함된다고 본 것은 정당하고" -/
  a1 : w.owed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Terminated w ∧ w.owed := by
  have _ := hf.f1
  have _ := hf.f3
  exact ⟨by simp [Terminated, hf.f2], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20070822
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2009도2357-3 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s19] 원문: "이 사건 근로계약은 포괄임금계약으로서 그 포괄임금에 연월차휴가수당이 포함되어 있다고 본 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 7. 27. 법률 제8561호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "그 포괄임금에 연월차휴가수당이 포함되어 있다고 본 것은 정당하고" -/
  a1 : ¬ w.owed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Offense w := by
  have _ := hf.f1
  exact not_offense_of_not_owed w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.WageSettlement.Cases.C2009Do2357
