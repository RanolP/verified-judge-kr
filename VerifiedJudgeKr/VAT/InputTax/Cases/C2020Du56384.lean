import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2023-08-31 선고 2020두56384 (부가가치세부과처분취소[부가가치세 매출세액에서 공제되는 매입세액 해당 여부가 문제된 사안])

원문: precedent-kr `세무/대법원/대법원_2023-08-31_2020두56384.md` (sha256 `f44bd6f2813aeabf…`).
문장 대장: `docs/vat17/ledger/2020두56384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2020Du56384

namespace I1

/-!
## 쟁점 2020두56384-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s31] 원문: "이 사건 매입세액은 오로지 비과세사업에 관련되므로, 이를 매출세액에서 공제할 수 없다"

**미증명** (rule_gap): 다툼은 건널목 관리·방호 용역이 별도의 비과세사업이고 매입세액이 그 사업에만 관련되는지다. 겸영과 실지귀속을 정하는 요건이 규칙에 없고, "비과세사업에만 관련"을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2012년 제2기부터 2017년 제1기까지" -/
  f1 : w.supplyYear = some 2012

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2012 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2020Du56384
