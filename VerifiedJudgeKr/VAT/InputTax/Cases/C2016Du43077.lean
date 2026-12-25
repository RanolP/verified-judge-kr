import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2016-10-13 선고 2016두43077 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-13_2016두43077.md` (sha256 `7365a362aab49bdf…`).
문장 대장: `docs/vat17/ledger/2016두43077.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du43077

namespace I1

/-!
## 쟁점 2016두43077-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 명의위장 사유(FalseSupplier)는 선의·무과실이 인정되지 않는다는 판단을 요구하는데 그 구절이 없다. 선의·무과실은 다투지 않았고, 원고들 대표이사가 명의를 빌려 업체를 운영했다는 사실을 판단으로 바꾸지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "‘성명’란에는 원고 1 대신 명의대여자들의 성명이 각각 기재된 사실" -/
  f1 : Item.supplier ∈ w.differs

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    differs := [Item.supplier] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2016Du43077
