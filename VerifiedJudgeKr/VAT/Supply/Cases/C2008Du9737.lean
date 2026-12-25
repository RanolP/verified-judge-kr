import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-12-11 선고 2008두9737 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-11_2008두9737.md` (sha256 `a3b5160b90363951…`).
문장 대장: `docs/vat6/ledger/2008두9737.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2008Du9737

namespace I1

/-!
## 쟁점 2008두9737-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s9] 원문: "재화의 공급이 아니라고 단정짓기는 어렵다"

**미증명** (rule_gap): 다툼은 명목상 거래인지다. 법원은 증명책임과 종합 판단을 들어 공급이 아니라고 단정하기 어렵다고 했다. 증명책임·명목거래 규칙이 없다. 사업자의 사업에 속한 재화(usedInBusiness)인지도 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "7개 사업자(이하 ‘이 사건 공급자’라 한다)" -/
  f1 : w.business = some .otherTaxable
  /-- [s9] 원문: "금지금(이하 ‘이 사건 금지금’이라 한다)" -/
  f2 : w.object = some .movable
  /-- [s9] 원문: "각 매입하고 매입 당일 이 사건 금지금을 인도받은" -/
  f3 : w.cause = some .sale
  /-- [s9] 원문: "그 대금을 모두 지급" -/
  f4 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Goods w ∧ Transferred w := by
  exact ⟨by simp [Goods, hf.f2], hf.f4, _, hf.f3, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .otherTaxable
    object := some .movable
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2008Du9737
