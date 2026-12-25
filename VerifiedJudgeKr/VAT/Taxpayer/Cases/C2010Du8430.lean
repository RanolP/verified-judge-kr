import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 2010-09-09 선고 2010두8430 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-09-09_2010두8430.md` (sha256 `20abfb9cb6551357…`).
문장 대장: `docs/vat3/ledger/2010두8430.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C2010Du8430

namespace I1

/-!
## 쟁점 2010두8430-1 — 보정용

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): s10에 사업형태를 갖추었다는 구절이 없고, 관리단의 주차료 징수가 "공급 자체를 업으로 함"에 해당한다는 인정도 없다. 사업자라는 말은 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "주차료를 징수하여 그 수입금액을 관리, 집행하는 업무를" -/
  f1 : w.supplier = some .subject

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "계속적·반복적으로 수행하는" -/
  a1 : w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    continuingIntent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C2010Du8430
