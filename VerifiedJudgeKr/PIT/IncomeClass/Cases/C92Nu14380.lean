import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1993-05-27 선고 92누14380 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-27_92누14380.md` (sha256 `38088dbc1a785056…`).
문장 대장: `docs/pit20/ledger/92누14380.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C92Nu14380

namespace I1

/-!
## 쟁점 92누14380-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s11] 원문: "위와 같은 취지의 원심판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "도서출판업을 영위하는 원고" -/
  f1 : w.industry = some .publishing
  /-- [s8] 원문: "인쇄용 필름을 복제하여 판매" -/
  f2 : w.payment = some .copySale
  /-- [s9] 원문: "위 책자의 인쇄용 필름은 원고의 사업인 도서출판업에 제공되는 것" -/
  f3 : w.usedInBusiness = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "사업용 고정자산인 저작권의 일부 양도 또는 출판권의 설정으로 볼 수 없다" -/
  a1 : ¬ w.fixedAssetTransfer

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BusinessIncome w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by simp [hf.f1], hf.f2, hf.f3, ha.a1⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    industry := some .publishing
    payment := some .copySale
    usedInBusiness := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C92Nu14380
