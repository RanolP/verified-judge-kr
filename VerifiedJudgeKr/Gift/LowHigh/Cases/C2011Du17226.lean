import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2013-09-13 선고 2011두17226 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-09-13_2011두17226.md` (sha256 `76d5eac10805e79d…`).
문장 대장: `docs/gift35/ledger/2011두17226.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2011Du17226

namespace I1

/-!
## 쟁점 2011두17226-1 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s13] 원문: "이와 다른 전제에서 한 피고의 이 사건 증여세 부과처분은 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: taxpayer_basis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제35조 제1항 제1호" -/
  f2 : w.lawBefore = some 7010
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2003. 12. 30. 대통령령 제18177호로 개정되기 전의 것) 제19조 제2항 제2호" -/
  f3 : w.decreeBefore = some 18177
  /-- [s12] 원문: "원고는 2003. 11. 10. 소외 1 회사의 최대주주이자 대표이사인 소외 2로부터 그 회사 주식 5만 주(이하 ‘이 사건 주식’이라고 한다)를 2,500만 원에 양수" -/
  f4 : w.dealDate = some 20031110 ∧ w.direction = .lowPurchase ∧ w.price = 25000000 ∧ w.qty = 1
  /-- [s12] 원문: "피고는 원고가 이 사건 주식 양수 당시 소외 1 회사의 임원으로 취임하기로 하는 고용계약을 체결하고 있었으므로 양도인인 소외 2의 사용인으로서 상증세법 시행령 제26조 제4항 제1호, 제19조 제2항 제2호 등이 규정한 특수관계에 있었다고 보아" -/
  f5 : w.grounds = [.reverse .employee]

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  refine ⟨Or.inr ⟨hf.f1, by simp [Pre2004, hf.f2]⟩, ?_⟩
  refine ⟨by simp [hf.f5], ?_⟩
  intro g hg
  simp [hf.f5] at hg
  subst hg
  simp [GroundRefuted, NewAct, hf.f1, Art19, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    decreeBefore := some 18177
    dealDate := some 20031110
    price := 25000000
    grounds := [.reverse .employee] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2011Du17226
