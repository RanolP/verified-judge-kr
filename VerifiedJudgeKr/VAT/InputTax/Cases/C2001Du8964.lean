import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2003-05-16 선고 2001두8964 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-05-16_2001두8964.md` (sha256 `37d2adc445be323c…`).
문장 대장: `docs/vat17/ledger/2001두8964.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2001Du8964

namespace I1

/-!
## 쟁점 2001두8964-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s9] 원문: "이 사건 세금계산서의 세액은 매출세액에서 공제하여야 할 매입세액에 해당한다"

**미증명** (no_facts): 착오 예외(시행령 제60조 제2항 제2호)의 "착오로 기재"를 말하는 사실 구절이 없다. 법원은 채무 미정산·사업자등록증 미제출 때문에 종전 운영자 명의로 적었다는 경위를 들고 곧바로 제2호를 적용했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "'공급받는 자의 등록번호'가 사실과 달리 소외 법인의 것으로 기재되어" -/
  f1 : Item.registrationNo ∈ w.differs
  /-- [s9] 원문: "소외 회사와 유류를 거래한 사실" -/
  f2 : w.supplied = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 실제 거래당사자로서 소외 회사와 유류를 거래한 사실을 쉽게 확인할 수 있는 경우" -/
  a1 : w.confirmed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some true
    confirmed := True
    differs := [Item.registrationNo] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2001Du8964
