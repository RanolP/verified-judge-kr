import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2009-06-25 선고 2007두5110 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-06-25_2007두5110.md` (sha256 `01c9c0185434fb39…`).
문장 대장: `docs/gift38/ledger/2007두5110.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2007Du5110

namespace I1

/-!
## 쟁점 2007두5110-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s10] 원문: "시행령 제29조 제2항의 해석·적용을 그르친 잘못"

이 판결이 스스로 세운 법리로 증명함: before_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "실권주를 1주당 10,000원에 인수함에 따른 증여의제가액" -/
  f1 : w.basis = some .capIncrease
  /-- [s10] 원문: "1999. 6. 14. 자 제1차 증자에 관하여는 그 후 같은 달 17.부터 같은 달 26.까지 이루어진 매매시의 1주당 거래가액을, 1999. 7. 30. 자 제3차 증자에 관하여는 그 후 같은 해 8. 2. 이루어진 제4차 증자시의 1주당 인수가액을 각 증자전의 1주당 평가가액으로 보아 한 이 사건 각 증여세 부과처분" -/
  f2 : w.valBase = some .afterIncreaseTrade

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact h.beforeValue hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    valBase := some .afterIncreaseTrade }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2007Du5110
