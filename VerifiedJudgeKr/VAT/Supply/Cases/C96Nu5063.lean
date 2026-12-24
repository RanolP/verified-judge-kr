import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-12-06 선고 96누5063 (부가가치세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_1996-12-06_96누5063.md` (sha256 `d851b0e028b9bac2…`).
문장 대장: `docs/vat6/ledger/96누5063.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C96Nu5063

namespace I1

/-!
## 쟁점 96누5063-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s14] 원문: "해당하는 것이라고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: selling_expense_in_price
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 칫솔진열대" -/
  f1 : w.object = some .movable
  /-- [s12] 원문: "판매 부대비용으로 처리하여 전액 손금에 산입" -/
  f2 : w.sellingExpenseDeducted = some true

theorem holding (w : World) (hf : Findings w) : ¬ BusinessGift w := by
  simp [BusinessGift, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    sellingExpenseDeducted := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C96Nu5063
