import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2004-11-26 선고 2003두4447 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-26_2003두4447.md` (sha256 `8aa00fe31046d98f…`).
문장 대장: `docs/gift35/ledger/2003두4447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2003Du4447

namespace I1

/-!
## 쟁점 2003두4447-1 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s21] 원문: "위 양도가액은 법 제34조의2 제2항의 '현저히 높은 가액'에 해당되지 않는다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: comparable_market
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것)" -/
  f1 : w.article = .ita34_2
  /-- [s21] 원문: "원고가 이 사건 주식을 소외 회사에 매도한 1994. 12. 6. 당시" -/
  f2 : w.direction = .highSale ∧ w.dealDate = some 19941206
  /-- [s21] 원문: "이 사건 주식의 양도가액인 1주당 9,000원" -/
  f3 : w.price = 9000
  /-- [s21] 원문: "1995. 3. 20.에 조흥증권주식회사의 고문변호사로 일하던 이석조가 조흥증권 주식 9,000주를 그와 특수관계에 있는 자가 아닌 조흥증권 직원들로부터 1주당 7,500원에 매수한 사실" -/
  f4 : (7500 : Int) ∈ w.comparables

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이 사건 주식의 시가는 적어도 이 사건 주식의 양도가액인 1주당 9,000원의 130분의 100에 해당하는 금액(약 6,923원) 이상이라고 봄이 상당하고" -/
  a1 : ∀ m, Market w m → w.price * 100 ≤ m * 130

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable w := by
  refine not_taxable_old_of_not_gap w hf.f1 ?_
  simp only [OldGap, hf.f2.1, OldHighGap]
  rintro ⟨m, hm, hg⟩
  have h := ha.a1 m hm
  rw [hf.f3] at h hg
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    direction := .highSale
    dealDate := some 19941206
    price := 9000
    comparables := [7500]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨rfl, rfl⟩, rfl, by simp [model]⟩, ⟨?_⟩⟩
  intro m h
  cases h with
  | comparable hc _ => simp [model] at hc; subst hc; simp [model]
  | appraisal hv _ => simp [model, World.base] at hv
  | supplementary hv _ => simp [model, World.base] at hv

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2003Du4447
