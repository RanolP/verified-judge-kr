import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2006-07-28 선고 2004두13844 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-07-28_2004두13844.md` (sha256 `e11bab05d96b6441…`).
문장 대장: `docs/vat17/ledger/2004두13844.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2004Du13844

namespace I1

/-!
## 쟁점 2004두13844-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s14] 원문: "원심의 위와 같은 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: land_value
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "1998. 12. 28. 법률 제5585호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 5585
  /-- [s13] 원문: "이 사건 잔디수목식재공사와 그린·티·벙커 조성공사 등으로 인하여 골프장 토지의 가격이 5배 이상 상승한 사실" -/
  f2 : w.landValueRaised = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.spenderOwnsLand = none

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : LandCost w := ⟨Or.inr hf.f1, by simp [hf.f3], Or.inr (Or.inr hf.f2)⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5585
    landValueRaised := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2004Du13844
