import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2009-06-23 선고 2008두13446 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-06-23_2008두13446.md` (sha256 `ad943cb7f1a69a1c…`).
문장 대장: `docs/vat17/ledger/2008두13446.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2008Du13446

namespace I1

/-!
## 쟁점 2008두13446-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s23] 원문: "재화의 공급이 아니라고 단정하기는 어렵다 할 것이다"

**미증명** (court_undetermined): 원심의 명목상 거래 판단에 법리오해가 있다며 파기환송했고, 세금계산서가 사실과 다른지는 확정하지 않았다. 예전 값은 deductible이다. 설령 공제 방향으로 읽어도 규칙에는 "재화의 공급이 있었다"에서 불공제 사유 없음을 끌어내는 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 금지금을 매입한 당일 홍콩 소재 수입상에게 전부 수출한 사실" -/
  f1 : w.zeroRatedSales = some true
  /-- [s22] 원문: "매입 당일 이 사건 금지금을 인도받은 다음 그 대금을 모두 지급" -/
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

end VJK.VAT.InputTax.Cases.C2008Du13446
