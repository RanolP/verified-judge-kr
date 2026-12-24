import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2006-11-23 선고 2005두4731 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-11-23_2005두4731.md` (sha256 `addf45e9a482c927…`).
문장 대장: `docs/cit19/ledger/2005두4731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2005Du4731

namespace I3

/-!
## 쟁점 2005두4731-3 — 보정용

법원의 결론: 손금에 산입한다
[s15] 원문: "경희종합건설에 대한 보증채무변제로 인한 구상채권은 위 대위변제 당시 이미 회수할 수 없는 채권으로서 당해 사업연도에 귀속된 대손금으로 보아 손금에 산입함이 상당할 것이나"

이 판결이 스스로 세운 법리로 증명함: guarantee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 위 분할 전 덕일건설의 보증채무를 대위변제할 당시" -/
  f1 : w.guaranteePaid = true
  /-- [s14] 원문: "국세결손처분을 받아 그에 대한 구상채권을 행사할 수 없는 상태였고" -/
  f2 : w.principalNoRecourse = true
  /-- [s14] 원문: "다른 공동연대보증인들에 대한 구상채권은 발생할 여지가 없다" -/
  f3 : w.noCosuretyClaim = true

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .guaranteeLoss hf.f1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guaranteePaid := true
    principalNoRecourse := true
    noCosuretyClaim := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2005두4731-4 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s15] 원문: "세원건설에 대한 보증채무변제로 인한 구상채권은 원고 스스로도 자인하고 있는 바와 같이 그 구상권행사가 가능하여 위 대위변제 당시 대손요건을 충족하였다고 볼 수 없으므로 이를 곧바로 당해 사업연도의 손금으로 산입할 수 없다"

이 판결이 스스로 세운 법리로 증명함: guarantee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "세원건설에 대한 보증채무 대위변제로 인한 구상채권" -/
  f1 : w.guaranteePaid = true
  /-- [s14] 원문: "2004년 이후부터 구상권 행사가 가능한 상태에 있었음" -/
  f2 : w.recourseAvailable = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .recourseLeft hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    guaranteePaid := true
    recourseAvailable := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.CIT.Deduction.Cases.C2005Du4731
