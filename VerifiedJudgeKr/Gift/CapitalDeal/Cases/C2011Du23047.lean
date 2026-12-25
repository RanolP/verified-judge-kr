import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2014-04-24 선고 2011두23047 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-04-24_2011두23047.md` (sha256 `ee14727e34733a9c…`).
문장 대장: `docs/gift38/ledger/2011두23047.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2011Du23047

namespace I1

/-!
## 쟁점 2011두23047-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s12] 원문: "적용할 법령 및 계산방법 등에 관한 법리를 오해"

이 판결이 스스로 세운 법리로 증명함: exchange_reorg
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "상증세법 제39조 제1항 제1호 (다)목을 적용하여" -/
  f1 : w.basis = some .capIncrease
  /-- [s11] 원문: "이 사건 주식의 포괄적 교환과정에서" -/
  f2 : w.comprehensiveExchange = true

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact (h.exchangeForm hf.f2).1 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease
    comprehensiveExchange := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2011Du23047
