import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2019-07-11 선고 2016두865 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-07-11_2016두865.md` (sha256 `15a60fb71c945cf1…`).
문장 대장: `docs/cit93/ledger/2016두865.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2016Du865

namespace I1

/-!
## 쟁점 2016두865-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s29] 원문: "법리를 오해하여 판결에 영향을 미친 잘못이 없다"

**미증명** (rule_gap): 5% 제한세율((가)목) 주장이 배척된 부분이다. 실질귀속자 TMW의 독일 거주 구성원 몫에는 15%가 적용되므로 `¬ Shielded`는 성립하지 않고, 규칙에 세율 단계가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 배당소득" -/
  f1 : w.asserted = .dividend
  /-- [m1] 원문: "독일연방공화국 간의 소득과 자본에 대한 조세" -/
  f2 : w.claimed = some .germany

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    claimed := some .germany }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두865-2 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s10] 원문: "원심의 위와 같은 판단은 환송판결의 취지에 따른 것으로서 정당하다"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 배당소득" -/
  f1 : w.asserted = .dividend
  /-- [m1] 원문: "독일연방공화국 간의 소득과 자본에 대한 조세" -/
  f2 : w.claimed = some .germany
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  f3 : w.taxedAs = .owner
  /-- [s9] 원문: "독일 거주자인 구성원" -/
  f4 : w.ownerState = some .germany

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (5개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  a1 : w.nominalLacksControl
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  a2 : w.otherControls
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  a3 : w.avoidancePurpose
  /-- [s9] 원문: "독일에서 포괄적인 납세의무를 부담하는 독일 거주자" -/
  a4 : w.liable
  /-- [s26] 원문: "15% 제한세율 적용을 주요한 목적으로 삼은 것이라고 보기 어렵다" -/
  a5 : ¬ w.mainPurposeTreatyUse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable .territorial w := by
  refine not_taxable_of_shield ⟨.germany, hf.f2, ⟨Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, hf.f4⟩, Or.inl ha.a4⟩, ?_⟩
  simp [Relief, TreatyExcluded, hf.f1, ha.a5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .dividend
    claimed := some .germany
    taxedAs := .owner
    ownerState := some .germany
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True
    liable := True
    mainPurposeTreatyUse := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두865-3 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하다
[s29] 원문: "법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: substance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 배당소득" -/
  f1 : w.asserted = .dividend
  /-- [m1] 원문: "독일연방공화국 간의 소득과 자본에 대한 조세" -/
  f2 : w.claimed = some .germany
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  f3 : w.taxedAs = .owner
  /-- [s9] 원문: "독일 거주자와 그렇지 않은 오스트리아" -/
  f4 : w.ownerState = some .other ∨ w.ownerState = some .luxembourg

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  a1 : w.nominalLacksControl
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  a2 : w.otherControls
  /-- [s26] 원문: "귀속명의자에 불과한 TMW Hansol" -/
  a3 : w.avoidancePurpose

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Shielded w := by
  refine not_shielded_of_states (s := .germany) hf.f2 (Or.inr ⟨⟨ha.a1, ha.a2, ha.a3⟩, by simp [hf.f3]⟩) (Or.inl ?_)
  rcases hf.f4 with h | h <;> simp [h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimed := some .germany
    ownerState := some .luxembourg
    taxedAs := .owner
    asserted := .dividend
    nominalLacksControl := True
    otherControls := True
    avoidancePurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.DomesticSource.Cases.C2016Du865
