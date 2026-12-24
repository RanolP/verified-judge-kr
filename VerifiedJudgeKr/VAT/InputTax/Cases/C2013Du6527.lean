import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2013-07-25 선고 2013두6527 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-25_2013두6527.md` (sha256 `02f1ee505d3daaae…`).
문장 대장: `docs/vat17/ledger/2013두6527.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2013Du6527

namespace I1

/-!
## 쟁점 2013두6527-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s10] 원문: "원심의 이러한 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: good_faith_supplier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "실제 공급자와 세금계산서상의 공급자가 다른 세금계산서에 해당하지만" -/
  f1 : Item.supplier ∈ w.differs

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 폐동의 실제 공급자가 사업자 명의를 위장하였다는 사실을 알지 못하였을 뿐만 아니라 이를 알지 못한 데에 과실이 있다고 보기도 어려워" -/
  a1 : w.noFaultRecognized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excused w := by
  have h : GoodFaithSupplier w := ⟨hf.f1, ha.a1⟩
  simp [Excused, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noFaultRecognized := True
    differs := [Item.supplier] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2013Du6527
