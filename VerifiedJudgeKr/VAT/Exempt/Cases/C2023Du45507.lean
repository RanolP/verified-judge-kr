import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2026-01-15 선고 2023두45507 (부가가치세및법인세부과처분취소[환급창구운영사업자가 제공한 용역이 ‘금전대부업과 유사한 용역’으로서 부가가치세법상 면세 대상인지 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2026-01-15_2023두45507.md` (sha256 `b618498880e3c6a1…`).
문장 대장: `docs/vat26/ledger/2023두45507.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2023Du45507

namespace I1

/-!
## 쟁점 2023두45507-1 — 검증용(사후 검증)

법원의 결론: 면세 대상이 아니다
[s23] 원문: "금전대부업 및 이와 유사한 용역을 공급하였다고 보기 어렵다"

**미증명** (rule_gap): 법리는 금전대부의 필수 요소를 '돌려받을 것을 전제로 금전을 교부해 신용을 제공'으로 정하지만, 선지급 후 정산이 신용 제공인지 필요비 선지출인지가 곧 다툼이고 이를 가르는 더 낮은 기준이 없다. 그 판단 하나를 전제로 받으면 결론과 같다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "원고는 면세판매자 대신 외국인관광객에게 면세판매자가 당초 징수하였던 부가가치세액에서 수수료를 공제한 금액을 환급해주고 다음 달 25일경 면세판매자로부터 이를 정산받았다" -/
  f1 : w.activity = .taxRefundAgency

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .taxRefundAgency }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2023Du45507
