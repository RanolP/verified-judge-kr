import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2002-06-28 선고 2002두2277 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-06-28_2002두2277.md` (sha256 `dbc95198cd16348b…`).
문장 대장: `docs/vat17/ledger/2002두2277.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du2277

namespace I1

/-!
## 쟁점 2002두2277-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s7] 원문: "소외 회사가 위장사업자라는 사실을 알지 못한 데 과실이 없었다고 보기는 어렵다"

이 판결이 스스로 세운 법리로 증명함: good_faith_supplier
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "소외 회사로부터 건설업면허를 대여받아 1995. 10. 20.경 소외 회사의 충남 공주출장소 사무실에서 소외 회사 대표이사 소외 1 명의로 원고와 이 사건 건물의 신축공사 도급계약을 체결하고 직접 이 사건 건물을 시공한 사실" -/
  f1 : Item.supplier ∈ w.differs

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "소외 회사가 위장사업자라는 사실을 알지 못한 데 과실이 없었다고 보기는 어렵다" -/
  a1 : ¬ w.noFaultRecognized

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  have h : FalseSupplier w := ⟨hf.f1, ha.a1⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    differs := [Item.supplier] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du2277
