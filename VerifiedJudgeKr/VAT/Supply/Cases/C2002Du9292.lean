import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2003-12-12 선고 2002두9292 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-12-12_2002두9292.md` (sha256 `0303128a1d96954e…`).
문장 대장: `docs/vat6/ledger/2002두9292.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2002Du9292

namespace I1

/-!
## 쟁점 2002두9292-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s11] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (rule_gap): 다툼은 사업상 증여인지다. 원심은 판매부대비용이고 대가가 유상 판매가에 포함된다고 했다. 그 판단(priceInMainSupply)을 전제로 받으면 곧 결론이라 순환이고, 판매촉진 목적·비용 처리 사정에서 끌어내는 조문·일반 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "정품(正品)을 대리점이나 직거래처에 무상 제공한" -/
  f1 : w.use = some .giftToCustomers
  /-- [s7] 원문: "무상 제공한" -/
  f2 : w.paid = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    use := some .giftToCustomers
    paid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2002Du9292
