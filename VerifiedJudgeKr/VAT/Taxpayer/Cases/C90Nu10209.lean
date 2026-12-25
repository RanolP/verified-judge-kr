import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1991-04-23 선고 90누10209 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-23_90누10209.md` (sha256 `4ba082d5ddb55d8f…`).
문장 대장: `docs/vat3/ledger/90누10209.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C90Nu10209

namespace I1

/-!
## 쟁점 90누10209-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s10] 원문: "이 사건 부과처분이 적법하다고 본 원심의 판단은 결론에 있어서 정당하다"

**미증명** (no_facts): 다툼은 거래징수를 못 한 경우의 납세의무이고 사업자성은 다투어지지 않았으나, 판결에 원고의 업(부품 도소매 등)이나 사업형태·계속적 의사를 말하는 인정 구절이 없다. s10의 "원고의 납세의무"는 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 그 판시의 자동차부품을 자동차보험회사 등에 공급하였음에도" -/
  f1 : w.supplier = some .subject

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C90Nu10209
