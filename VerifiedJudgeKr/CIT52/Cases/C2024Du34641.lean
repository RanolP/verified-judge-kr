import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2026-06-24 선고 2024두34641 (법인세부과처분및소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-06-24_2024두34641.md` (sha256 `753305428b221008…`).
문장 대장: `docs/cit52/ledger/2024두34641.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2024Du34641

namespace I3

/-!
## 쟁점 2024두34641-3 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다
[s24] 원문: "원심의 위와 같은 판단에 무수익 자산의 매입 등의 해석에 관한 법리를 오해하거나 필요한 심리를 다하지 아니한 잘못이 없다"

**미증명** (no_facts): 법원은 제88조 제1항 제2호(무수익 자산)만 판단했다. 규칙의 매입 유형은 고가매입(제1호)도 포함하는데, 매입가액과 시가를 말하는 구절이 없어 고가매입이 아니라는 점을 끌어낼 수 없다. 특수관계나 경제적 합리성에 관한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것) 제52조 제4항" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2019. 2. 12. 대통령령 제29529호로 개정되기 전의 것) 제88조 제1항 제2호" -/
  f2 : w.decreeBefore = some 29529
  /-- [s26] 원문: "원고가 취득한 소외 회사 주식의 매입대금" -/
  f3 : w.form = .purchase

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고가 취득한 소외 회사 주식은 무수익 자산에 해당하지 않는다" -/
  a1 : ¬ w.noYield

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w → Above w := by
  intro h
  simp only [TypeMet, hf.f3] at h
  exact h.resolve_right ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 29529
    form := .purchase }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2024Du34641
