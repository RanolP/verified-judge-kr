import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2001-02-09 선고 99두10810 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-02-09_99두10810.md` (sha256 `c6b0376024d36732…`).
문장 대장: `docs/vat26/ledger/99두10810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C99Du10810

namespace I1

/-!
## 쟁점 99두10810-1 — 보정용

법원의 결론: 면세 대상이다
[s7] 원문: "우리 나라에서 생산된 쌀겨의 공급에 대하여는 부가가치세가 면제된다"

**미증명** (rule_gap): 껍질을 벗겨 분리하는 가공이 '원생산물의 본래의 성상이 변하지 아니하는 정도의 원시가공'인지가 곧 다툼이고 판단 하나가 결론이다(82누400과 같은 쟁점). 비식용 농산물의 원시가공은 시행령 제28조 제2항에 예시가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "'식용에 공하지 아니하는 농산물'에 해당하고" -/
  f1 : w.edible = some false
  /-- [s7] 원문: "우리 나라에서 생산된 쌀겨" -/
  f2 : w.domestic = some true
  /-- [s7] 원문: "쌀겨의 공급" -/
  f3 : w.activity = .goodsSale

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.natureUnchanged → Exempt w := by
  intro hn
  have h : FoodExempt w :=
    ⟨Or.inl hf.f3, Or.inr ⟨hf.f1, hf.f2, Or.inr hn⟩⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    edible := some false
    domestic := some true
    activity := .goodsSale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C99Du10810
