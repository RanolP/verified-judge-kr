import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2002-01-25 선고 2000두10489 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-01-25_2000두10489.md` (sha256 `46cdebec91aecd79…`).
문장 대장: `docs/inh60/ledger/2000두10489.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2000Du10489

namespace I1

/-!
## 쟁점 2000두10489-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s8] 원문: "같은 취지의 원심판결은 정당하고, 거기에 법 제66조의 해석에 관한 법리오해 및 심리미진의 위법이 있다 할 수 없다"

**미증명** (rule_gap): 쟁점은 법 제66조(저당권 등이 설정된 재산의 평가 특례)를 증여재산에 적용할 수 있는지다. 규칙은 법 제66조를 옮기지 않았고, World의 평가방법(market·supplementary)으로는 제66조에 따른 평가를 나타낼 수 없다. 또 판결문에는 과세관청이 이 사건 재산을 어떻게 평가했는지, 증여일이 언제인지를 말하는 사실 문장이 없다(s7은 법령 내용과 일반 법리뿐이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(1998. 12. 28. 법률 제5582호로 개정되기 전의 것) 제60조, 제66조" -/
  f1 : w.act = some .ietga

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2000Du10489
