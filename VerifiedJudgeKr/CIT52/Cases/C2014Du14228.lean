import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2017-02-03 선고 2014두14228 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-02-03_2014두14228.md` (sha256 `f986c5aaad859a28…`).
원심: 서울고등법원 2014-10-16 선고 2012누15465, precedent-kr `세무/하급심/서울고등법원_2014-10-16_2012누15465.md` (sha256 `50a5c015170361fc…`).
제1심: 서울행정법원 2012-05-04 선고 2011구합19963, precedent-kr `세무/하급심/서울행정법원_2012-05-04_2011구합19963.md` (sha256 `a99a3278404b45c0…`).
문장 대장: `docs/cit52/ledger/2014두14228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2014Du14228

namespace I1

/-!
## 쟁점 2014두14228-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다
[s24] 원문: "부당행위계산 부인규정을 적용할 수 있다고 보아 피고가 한 이 사건 처분은 위법하다"

**미증명** (rule_gap): 법원은 과세관청이 시가(VI 주식의 보충적 평가액 1주당 미화 83.51달러)를 증명하지 못했다는 이유로 처분을 위법하다고 했다. 규칙에서 자본거래(불균등 감자)의 유형 해당은 평가 술어 benefitToRelated 하나로 정해지고 시가(Market)와 이어져 있지 않으며, 시가 증명책임도 규칙에 없다. 법원은 이익 분여가 없다거나 경제적 합리성이 있다고 판단하지 않았으므로 ¬ Denied w를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2006. 3. 24. 법률 제7908호로 개정되기 전의 것) 제52조 제2항" -/
  f1 : w.lawBefore = some 7908
  /-- [m1] 원문: "구 법인세법 시행령(2003. 12. 30. 대통령령 제18174호로 개정되기 전의 것) 제89조 제2항 제2호" -/
  f2 : w.decreeBefore = some 18174
  /-- [s18] 원문: "원고가 보유한 주식 150,040주 중 131,040주만을 1주당 미화 50달러에 감자" -/
  f3 : w.form = .capital
  /-- [s18] 원문: "VI는 2003. 7. 3. 남영산업의 주식은 그대로 둔 채" -/
  f4 : w.actDate = 20030703
  /-- [s25] 원문: "미국의 비상장회사인 VI의 주식" -/
  f5 : w.asset = .unlistedShare

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "이 사건 유상감자 당시의 VI 주식 가액을 그 순손익가치로 평가할 수 없으므로" -/
  a1 : ¬ w.supplementaryLawful
  /-- [s17] 원문: "법인세법상 원고의 특수관계자인 남영산업 주식회사" -/
  a2 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7908
    decreeBefore := some 18174
    form := .capital
    actDate := 20030703
    asset := .unlistedShare
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨by simp [model, World.base], Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2014Du14228
