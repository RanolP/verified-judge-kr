import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2009-06-23 선고 2008두13446 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-06-23_2008두13446.md` (sha256 `ad943cb7f1a69a1c…`).
문장 대장: `docs/vat6/ledger/2008두13446.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2008Du13446

namespace I1

/-!
## 쟁점 2008두13446-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s23] 원문: "재화의 공급이 아니라고 단정하기는 어렵다"

**미증명** (rule_gap): 다툼은 명목상 거래인지다. 법원은 증명책임(과세관청)과 종합 판단을 들어 공급이 아니라고 단정하기 어렵다고 했다. 증명책임 규칙이 없고, 공급자들의 과세사업(business)을 말하는 인정 문장도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "366kg의 금지금" -/
  f1 : w.object = some .movable
  /-- [s22] 원문: "각 매입하고 매입 당일 이 사건 금지금을 인도받은" -/
  f2 : w.cause = some .sale
  /-- [s22] 원문: "인도받은 다음 그 대금을 모두 지급" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f1], hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2008Du13446
