import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2012-05-24 선고 2011두9140 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-24_2011두9140.md` (sha256 `c73032c627379123…`).
문장 대장: `docs/inh60/ledger/2011두9140.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2011Du9140

namespace I1

/-!
## 쟁점 2011두9140-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s21] 원문: "이 사건 각 증여세 부과처분이 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: atypical_profit_barred, line_change_sales_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "비상장법인인 소외 1 회사의 주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s14] 원문: "보충적 평가방법에 따라 소외 1 회사 주식의 1주당 가액을 14,495원으로 산정한 다음, 이를 기초로 증여재산가액을 산출하여 이 사건 각 증여세 부과처분을 한 사실" -/
  f3 : w.method = .supplementary
  /-- [s14] 원문: "이 사건 각 증여세 부과처분을 한 사실" -/
  f4 : w.cause = .gift
  /-- [s14] 원문: "2004. 10. 4. 상증세법 제35조 제3항 등이 규정한 특수관계에 있는 자들로부터 비상장법인인 소외 1 회사의 주식 합계 252,000주를 1주당 3,500원에 취득하고" -/
  f5 : w.baseDate = 20041004
  /-- [s14] 원문: "상증세법 시행령 제54조 제1항, 제56조 제1항 제1호의 규정에 의한 보충적 평가방법에 따라 소외 1 회사 주식의 1주당 가액을 14,495원으로 산정한" -/
  f6 : w.profitBasis = some .pastThreeYears
  /-- [s14] 원문: "사업목적이 변경된 후인 1999년부터 2001년까지는 매출액이 전혀 없었으며" -/
  f7 : w.noSalesBefore = some 20020101

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → ProfitBasisMisused w := by
  intro hs
  have hb := hf.f5
  exact ⟨by simp [NewLaw, hf.f1], by rw [hb]; decide, by rw [hb]; decide, hf.f2, Or.inr (Or.inr (Or.inl ⟨by rw [hb]; decide, _, hf.f7, by rw [hb]; decide⟩)), Or.inl hf.f6, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    asset := .unlistedShare
    method := .supplementary
    cause := .gift
    baseDate := 20041004
    profitBasis := some .pastThreeYears
    noSalesBefore := some 20020101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2011Du9140
