import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2004-11-26 선고 2003두4447 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-26_2003두4447.md` (sha256 `8aa00fe31046d98f…`).
문장 대장: `docs/inh60/ledger/2003두4447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du4447

namespace I1

/-!
## 쟁점 2003두4447-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s21] 원문: "원고의 소외 회사에 대한 이 사건 주식의 양도가 '현저히 높은 가액'으로 이루어졌음을 전제로 한 이 사건 처분은 위법하다고 할 것이다"

**미증명** (rule_gap): 법원의 결론은 양도가액(1주당 9,000원)이 구 상속세법 제34조의2 제2항의 '현저히 높은 가액'(평가액의 100분의 130 이상)에 해당하지 않는다는 것인데, 고가양도 증여의제 요건은 규칙에 없다. 법원은 시가를 특정 가액으로 인정하지 않고 '적어도 약 6,923원 이상'이라는 하한만 판단했고, 1995. 3. 20. 자 매매(7,500원)가 객관적 교환가치를 반영한다거나 그 사이 가격변동이 없다는 판단 구절이 없어 ¬ HardToAssess w도 끌어낼 수 없다. 과세관청이 이 사건 처분에서 어떤 평가방법을 썼는지 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s21] 원문: "원고가 이 사건 주식을 소외 회사에 매도한 1994. 12. 6. 당시 이 사건 주식의 시가는" -/
  f2 : w.baseDate = 19941206
  /-- [s21] 원문: "조흥증권 주식은 비상장주식이지만" -/
  f3 : w.asset = .unlistedShare
  /-- [s21] 원문: "변금주(당시 주식회사 태평양의 회장인 서성환의 처)는 1994. 2. 7. 특수관계에 있는 자인 주식회사 태평양에게 조흥증권 주식 50,000주를 주당 7,000원에 매도한 사실" -/
  f4 : { kind := .sale, amount := 7000, date := some 19940207, own := true } ∈ w.evidence
  /-- [s21] 원문: "1995. 3. 20.에 조흥증권주식회사의 고문변호사로 일하던 이석조가 조흥증권 주식 9,000주를 그와 특수관계에 있는 자가 아닌 조흥증권 직원들로부터 1주당 7,500원에 매수한 사실" -/
  f5 : { kind := .sale, amount := 7500, date := some 19950320, own := true } ∈ w.evidence

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "이 사건 주식의 양도당시의 시가를 그 시점으로부터 10개월 전에 특수관계자 사이에서 이루어진 매매의 거래가액을 기초로 하여 1주당 7,000원이라고 인정한 것은 잘못이지만" -/
  a1 : ¬ MarketValue w { kind := .sale, amount := 7000, date := some 19940207, own := true }

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    baseDate := 19941206
    asset := .unlistedShare
    evidence := [{ kind := .sale, amount := 7000, date := some 19940207, own := true }, { kind := .sale, amount := 7500, date := some 19950320, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, by simp [model, World.base], by simp [model, World.base]⟩, ⟨?_⟩⟩
  exact not_market_of_not_sound (fun h => h)

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2003Du4447
