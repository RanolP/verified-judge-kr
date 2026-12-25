import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 2004-03-11 선고 2003두10824 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-03-11_2003두10824.md` (sha256 `02d3805a37e22db5…`).
문장 대장: `docs/pit101/ledger/2003두10824.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C2003Du10824

namespace I1

/-!
## 쟁점 2003두10824-1 — 보정용

법원의 결론: 부당행위계산 부인 처분이 적법하다
[s8] 원문: "원고의 임대소득을 추계하여 소득세를 부과한 피고의 조치는 적법"

**미증명** (rule_gap): 다툼은 개별공시지가에 연 5% 기대수익률을 곱한 추계 방법의 적법성인데 규칙에 추계 방법의 적법 요건이 없다. 부인 요건 자체는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제55조" -/
  f1 : w.basis = .art55
  /-- [s8] 원문: "원고의 임대소득을 추계" -/
  f2 : w.income = .realEstateRent
  /-- [s8] 원문: "위 토지를 무상사용하도록 하여 왔는데" -/
  f3 : w.deal = .provide
  /-- [s8] 원문: "위 토지를 무상사용하도록" -/
  f4 : w.price = 0

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "특수관계에 있는 소외 주식회사 세경" -/
  a1 : w.relatedFound

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : IncomeCovered w ∧ Related w ∧ TypeMet w := by
  exact ⟨by simp [IncomeCovered, hf.f1, hf.f2], Or.inr (Or.inr (Or.inr ha.a1)), by simp [TypeMet, hf.f1, hf.f3, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55
    income := .realEstateRent
    deal := .provide
    price := 0
    relatedFound := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C2003Du10824
