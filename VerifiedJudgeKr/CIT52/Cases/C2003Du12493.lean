import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2004-10-27 선고 2003두12493 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-10-27_2003두12493.md` (sha256 `2ecd0bb9aebeefb5…`).
문장 대장: `docs/cit52/ledger/2003두12493.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2003Du12493

namespace I1

/-!
## 쟁점 2003두12493-1 — 보정용

법원의 결론: 부인하지 않는다
[s11] 원문: "원심의 위와 같은 인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 법원은 시가의 입증책임이 과세관청에 있는데(s7) 피고가 든 거래가액은 어느 것도 정상적인 시가가 아니라는 이유로 부인하지 않았다. 규칙에는 입증책임이 없어 '시가 증명이 없다'에서 ¬ Below w, ¬ Denied w를 끌어낼 수 없다. 규칙으로 끌어내려면 다른 비교 거래·감정가액·보충적 평가액 등 시가 자료가 없다는 사실과 거래 형태·거래가액이 필요한데, 판례내용에는 원고가 이 사건 주식을 누구에게 얼마에 양도했는지조차 적혀 있지 않다. 피고가 든 둘째 거래사례(1주당 5,000원)를 비교 거래가격으로 쓸 수 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m5] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "성우정보통신 주식회사가 1998. 10. 8. 정몽훈에게 그 소유 주식 70만주를 1주당 5,000원에 양도한 것은 회사와 대주주라는 특수관계인 사이에 이루어진 거래" -/
  f3 : ({ amount := 5000, unrelated := false } : Comparable) ∈ w.comparables

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 거래가액 또한 이 사건 주식의 객관적 교환가치를 적정하게 반영하는 것이라고 볼 수 없고" -/
  a1 : ¬ w.comparableFit { amount := 5000, unrelated := false }

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ComparableOk w { amount := 5000, unrelated := false } := by
  have _ := hf.f3
  intro h
  exact ha.a1 h.2.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    comparables := [{ amount := 5000, unrelated := false }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, by simp [model]⟩, ⟨?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2003Du12493
