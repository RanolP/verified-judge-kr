import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2004-05-14 선고 2003두12615 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-05-14_2003두12615.md` (sha256 `dce52807844e26b0…`).
문장 대장: `docs/vat3/ledger/2003두12615.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2003Du12615

namespace I1

/-!
## 쟁점 2003두12615-1 — 보정용

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s8] 원문: "원심의 사실인정과 판단은 옳은 것으로 수긍이 가고"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. 공병 수집·공급의 기간과 금액에서 사업형태를 끌어내는 규칙이 없다. X는 원고가 아니라 매입처다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "계속적·반복적으로 많은 양의 박카스 공병을 수집하여 원고 및 소외 2 회사에 공급하였고" -/
  f1 : w.supplier = some .subject

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "부가가치를 창출해 낼 수 있는 정도의 사업형태를 갖추고" -/
  a1 : w.bizForm
  /-- [s7] 원문: "계속적이고 반복적인 의사로 재화 또는 용역을 공급하는" -/
  a2 : w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    bizForm := True
    continuingIntent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C2003Du12615
