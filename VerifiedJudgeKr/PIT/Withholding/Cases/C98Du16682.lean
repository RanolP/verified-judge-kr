import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2000-03-28 선고 98두16682 (갑종근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-03-28_98두16682.md` (sha256 `02159cdfe23ee08f…`).
문장 대장: `docs/pit127/ledger/98두16682.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C98Du16682

namespace I1

/-!
## 쟁점 98두16682-1 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s12] 원문: "제척기간 등이 경과한 이후에 이루어졌는지 여부에 관계없이 허용된다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: ground_change
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "위 소외인들이 지급받은 위 각 금액이" -/
  f1 : w.sameIncomeAmount = true
  /-- [s12] 원문: "피고가 사실심 변론종결시까지 소득처분에 의한 상여와는 별도로" -/
  f2 : w.changedBeforeFactClose = true
  /-- [s12] 원문: "소득세법 제21조 제1항 제1호 (가)목 소정의 근로소득 또는 제25조 제1항 제12호 소정의 기타소득으로서 각 현실적으로 귀속되었다고 주장함으로써 처분사유를 변경하는 것은" -/
  f3 : w.newGroundKinds = [.wageA, .otherIncome]

theorem holding (w : World) (hf : Findings w) : GroundChangeAllowed w := by
  refine ⟨hf.f1, hf.f2, by simp [hf.f3], ?_⟩
  rw [hf.f3]; decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sameIncomeAmount := true
    changedBeforeFactClose := true
    newGroundKinds := [.wageA, .otherIncome] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두16682-2 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s18] 원문: "기타소득에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고로부터 위 영업권 취득자금의 반환 명목으로 각 지급받은 이 사건 금원 자체이므로" -/
  f1 : w.benefit = some .cash

theorem holding (w : World) (hf : Findings w) : ¬ MayBeItem12Income w := by
  intro h
  unfold MayBeItem12Income at h
  rw [hf.f1] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    benefit := some .cash }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 98두16682-3 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s23] 원문: "채증법칙을 위배하거나 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "소외 2의 부동산소득금액 및 소외 3의 사업소득금액까지 합산하여" -/
  f1 : Kind.realEstate ∈ w.baseIncludes

theorem holding (w : World) (hf : Findings w) : BaseHasUnlistedIncome w := by
  exact ⟨.realEstate, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseIncludes := [.realEstate] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C98Du16682
