import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2006-03-23 선고 2005두15144 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-03-23_2005두15144.md` (sha256 `8850d5ce80ec5bc8…`).
문장 대장: `docs/inh60/ledger/2005두15144.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du15144

namespace I1

/-!
## 쟁점 2005두15144-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s14] 원문: "이는 상속에 의하여 취득한 협회등록주식의 양도차익 산정에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법을 저지른 것이라 할 것이고"

이 판결이 스스로 세운 법리로 증명함: inherited_cost_market
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제60조 제1항" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "상속에 의하여 취득한 이 사건 주식" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "상속에 의하여 취득한 협회등록주식의 양도차익 산정에 관한 법리를 오해하여" -/
  f3 : w.asset = .listedShare
  /-- [s14] 원문: "환산한 가액을 취득가액으로 하여 이 사건 처분을 한 것" -/
  f4 : w.convertedCost = true

theorem holding (w : World) (hf : Findings w) : ConvertedCostBarred w := by
  have hn : NewLaw w := by simp [NewLaw, hf.f1]
  exact ⟨hn, hf.f2, hf.f4, Or.inl ⟨hn, hf.f3⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    asset := .listedShare
    convertedCost := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2005Du15144
