import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2010-12-23 선고 2009두12150 (과세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-12-23_2009두12150.md` (sha256 `56fec48363146e8e…`).
문장 대장: `docs/acq10/ledger/2009두12150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2009Du12150

namespace I1

/-!
## 쟁점 2009두12150-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s11] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있다"

이 판결이 스스로 세운 법리로 증명함: for_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2005. 12. 31. 법률 제7843호로 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 7843
  /-- [m1] 원문: "구 지방세법 시행령 (2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s10] 원문: "피고가 이를 이 사건 건축물의 취득가격에 산입하여 한 이 사건 처분" -/
  f3 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 주택분양보증수수료는 그 본질에 있어 주택 분양을 위한 비용이라 할 수 있는 점" -/
  a1 : w.forSale
  /-- [s10] 원문: "이 사건 건축물 자체의 가격은 물론 그 이외에 실제로 이 사건 건축물 자체의 가격으로 지급되었다고 볼 수 있거나 그에 준하는 취득절차비용 등 간접비용에도 포함된다고 할 수 없으므로" -/
  a2 : ¬ w.ownPrice ∧ ¬ w.paidAsPrice ∧ ¬ w.procedureCost

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostUnlawful w := by
  exact costUnlawful_of_out w hf.f3 (Or.inr (Or.inr (Or.inr (Or.inl ha.a1))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7843
    decreeBefore := some 21975
    costInBase := some true
    forSale := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2009Du12150
