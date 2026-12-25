import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2004-02-13 선고 2002두7005 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두7005.md` (sha256 `e010360add999238…`).
문장 대장: `docs/cit52/ledger/2002두7005.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2002Du7005

namespace I1

/-!
## 쟁점 2002두7005-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s8] 원문: "법인의 이익을 분여하였다고 볼 수 있는 경우에는 부인의 대상이 된다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 거래일·사업연도가 없다(시점 없음). 구 시행령 제46조 제1항 제3호의 출자 비율은 대통령령 제13195호(부칙 제2조: 1991. 1. 1. 이후 최초 개시 사업연도) 전에는 35%였고, 판결이 인정한 것은 "30% 이상"이다. 30% 기준의 적용 시점을 판결문에서 정할 수 없어 특수관계를 증명하지 못한다. 제1심(2001구419)에는 인수일이 있으나 이 대장의 판결문이 아니어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "원고가 소외 1 회사 발행의 신주를 액면가로 인수한 것" -/
  f3 : w.form = .newShare
  /-- [s10] 원문: "비공개법인이고" -/
  f4 : w.asset = .unlistedShare
  /-- [s10] 원문: "원고 및 소외 1 회사는 동일인 내지 가족 등이 발행주식 총수의 100분의 30 이상을 출자하고 있는" -/
  f5 : ∃ r, 300 ≤ r ∧ Tie.investee (some r) ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 무시한 비정상적인 거래행위" -/
  a1 : ¬ w.rational
  /-- [s10] 원문: "원고가 소외 1 회사 발행의 신주를 액면가로 인수한 것은 증자명목으로 특수관계자에게 자금을 무상 지원한 것과 다름없는 것" -/
  a2 : AboveAny w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Investee30 w → Denied w := by
  intro h30
  obtain ⟨r, hr, hmem⟩ := hf.f5
  refine ⟨Or.inl ⟨.investee (some r), hmem, ?_⟩, ?_, ha.a1⟩
  · simp only [TieQualifies]
    exact Or.inl (Or.inr (Or.inl ⟨hr, h30⟩))
  · simp only [TypeMet, hf.f3]
    exact ⟨ha.a2, Or.inl (by simp [OldLaw, hf.f1])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .newShare
    asset := .unlistedShare
    tiesFromTaxpayer := [.investee (some 300)]
    price := 1
    comparables := [{ amount := 0 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨300, by decide, by simp [model, World.base]⟩⟩, ⟨by simp [model, World.base], ⟨0, .comparable { amount := 0 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002두7005-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s11] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (no_facts): 판결문에 거래일·사업연도가 없다(시점 없음). 구 시행령 제46조 제1항 제3호의 출자 비율은 대통령령 제13195호(부칙 제2조: 1991. 1. 1. 이후 최초 개시 사업연도) 전에는 35%였고, 판결이 인정한 것은 "30% 이상"이다. 30% 기준의 적용 시점을 판결문에서 정할 수 없어 특수관계를 증명하지 못한다. 제1심(2001구419)에는 인수일이 있으나 이 대장의 판결문이 아니어서 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "원고가 소외 1 회사 발행의 신주를 액면가로 인수한 것" -/
  f3 : w.form = .newShare
  /-- [s10] 원문: "비공개법인이고" -/
  f4 : w.asset = .unlistedShare
  /-- [s10] 원문: "원고 및 소외 1 회사는 동일인 내지 가족 등이 발행주식 총수의 100분의 30 이상을 출자하고 있는" -/
  f5 : ∃ r, 300 ≤ r ∧ Tie.investee (some r) ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "건전한 사회통념이나 상관행에 비추어 경제적 합리성을 무시한 비정상적인 거래행위" -/
  a1 : ¬ w.rational
  /-- [s10] 원문: "원고가 소외 1 회사 발행의 신주를 액면가로 인수한 것은 증자명목으로 특수관계자에게 자금을 무상 지원한 것과 다름없는 것" -/
  a2 : AboveAny w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Investee30 w → Denied w := by
  intro h30
  obtain ⟨r, hr, hmem⟩ := hf.f5
  refine ⟨Or.inl ⟨.investee (some r), hmem, ?_⟩, ?_, ha.a1⟩
  · simp only [TieQualifies]
    exact Or.inl (Or.inr (Or.inl ⟨hr, h30⟩))
  · simp only [TypeMet, hf.f3]
    exact ⟨ha.a2, Or.inl (by simp [OldLaw, hf.f1])⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .newShare
    asset := .unlistedShare
    tiesFromTaxpayer := [.investee (some 300)]
    price := 1
    comparables := [{ amount := 0 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨300, by decide, by simp [model, World.base]⟩⟩, ⟨by simp [model, World.base], ⟨0, .comparable { amount := 0 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2002Du7005
