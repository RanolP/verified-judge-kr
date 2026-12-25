import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2018-03-29 선고 2012두27787 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-29_2012두27787.md` (sha256 `c38a55a56fb1137e…`).
문장 대장: `docs/gift38/ledger/2012두27787.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2012Du27787

namespace I1

/-!
## 쟁점 2012두27787-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s21] 원문: "상증세법 제35조 제2항을 적용하여 증여세를 과세할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: exchange_reorg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "상증세법 제35조 제2항을 적용하여 원고 2에게 증여세를 과세" -/
  f1 : w.basis = some .lowPrice
  /-- [s21] 원문: "주식의 포괄적 교환에 의하여 얻은 이익" -/
  f2 : w.comprehensiveExchange = true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact (h.exchangeForm hf.f2).2 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .lowPrice
    comprehensiveExchange := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2012Du27787
