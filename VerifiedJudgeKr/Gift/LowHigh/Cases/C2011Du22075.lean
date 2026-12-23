import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2011-12-22 선고 2011두22075 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-12-22_2011두22075.md` (sha256 `c2e1541390b554f1…`).
문장 대장: `docs/gift35/ledger/2011두22075.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2011Du22075

namespace I1

/-!
## 쟁점 2011두22075-1 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: justification_burden, supplementary_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제35조 제2항" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제35조 제2항" -/
  f2 : w.lawBefore = some 8828
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2008. 2. 22. 대통령령 제20621호로 개정되기 전의 것) 제26조 제6항" -/
  f3 : w.decreeBefore = some 20621
  /-- [s11] 원문: "원고가 이 사건 교환계약에 따라 보유하던 지엠기획의 주식 160,000주를 엠넷미디어에 이전하고 그 대가로 엠넷미디어의 신주 451,758주를 교부받은 것" -/
  f4 : w.direction = .highSale ∧ w.qty = 160000 ∧ w.nonCashConsideration = true
  /-- [s11] 원문: "주식의 포괄적 교환에 따라 완전모회사의 주식을 배정받은 원고" -/
  f5 : w.shareSwap = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 교환계약에 따라 엠넷미디어에 지엠기획의 주식을 이전한 지엠기획의 주주는 모두 엠넷미디어와 ‘특수관계에 있는 자’에 해당하지 않고" -/
  a1 : ¬ Related w
  /-- [s11] 원문: "거래의 관행상 정당한 사유 없이 시가보다 현저히 높은 가액으로 재산을 양도한 경우에 해당한다고 볼 수 없으므로" -/
  a2 : ¬ (w.noJustification ∧ UnrelatedGap w)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable w := by
  rintro (⟨_, h, _⟩ | ⟨_, _, h, _⟩ | ⟨_, _, (⟨h, _⟩ | ⟨_, hu, hg⟩)⟩)
  · exact ha.a1 h
  · exact ha.a1 h
  · exact ha.a1 h
  · exact ha.a2 ⟨hu.1, hg⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    decreeBefore := some 20621
    direction := .highSale
    qty := 160000
    nonCashConsideration := true
    shareSwap := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, rfl⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Related]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2011Du22075
