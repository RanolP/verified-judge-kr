import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1982-02-09 선고 80누597 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1982-02-09_80누597.md` (sha256 `ac36cc73d17aaa44…`).
문장 대장: `docs/vat26/ledger/80누597.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C80Nu597

namespace I1

/-!
## 쟁점 80누597-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s20] 원문: "본건 타피오카칩이 부가가치세의 면세대상이라고 판시한 원심의 조처는 적절하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "전분 또는 사료제조에 사용되는 식용작물인 사실" -/
  f1 : w.edible = some true
  /-- [s18] 원문: "원고는 타피오카 경근을 칩으로 자른 상태의 것을 수입하였다는 사실" -/
  f2 : w.activity = .goodsImport
  /-- [s18] 원문: "원고는 타피오카 경근을 칩으로 자른 상태의 것을 수입하였다는 사실" -/
  f3 : w.processing = some .cutting

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "원고는 원생산물을 절간, 포장 등의 1차 가공만을 거친 상태로 수입한 것" -/
  a1 : w.natureUnchanged
  /-- [s18] 원문: "“별표 1” 기재의 관세율 번호표 “0706”에 해당하는 식료품" -/
  a2 : w.listedFood = some true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have h : FoodExempt w :=
    ⟨Or.inr (Or.inl hf.f2), Or.inl ⟨hf.f1, Or.inl ha.a2, by simp [PrimaryOnly, ha.a1]⟩⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    edible := some true
    activity := .goodsImport
    processing := some .cutting
    natureUnchanged := True
    listedFood := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C80Nu597
