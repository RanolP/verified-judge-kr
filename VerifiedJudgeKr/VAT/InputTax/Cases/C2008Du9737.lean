import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2008-12-11 선고 2008두9737 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-11_2008두9737.md` (sha256 `a3b5160b90363951…`).
문장 대장: `docs/vat17/ledger/2008두9737.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2008Du9737

namespace I1

/-!
## 쟁점 2008두9737-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "재화의 공급이 아니라고 단정짓기는 어렵다"

**미증명** (court_undetermined): 원심의 명목상 거래 판단에 법리오해가 있다며 파기환송했고, 세금계산서가 사실과 다른지는 확정하지 않았다. 예전 값은 deductible이다. 설령 공제 방향으로 읽어도 규칙에는 "재화의 공급이 있었다"에서 불공제 사유 없음을 끌어내는 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "매입한 당일 또는 그 다음날 홍콩 소재 수입상들에게 수출하고" -/
  f1 : w.zeroRatedSales = some true
  /-- [s9] 원문: "매입 당일 이 사건 금지금을 인도받은 다음 그 대금을 모두 지급" -/
  f2 : w.supplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    zeroRatedSales := some true
    supplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2008Du9737
