import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2005-04-29 선고 2003두15249 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-04-29_2003두15249.md` (sha256 `b1e1248c05a91195…`).
문장 대장: `docs/cit52/ledger/2003두15249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2003Du15249

namespace I1

/-!
## 쟁점 2003두15249-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s8] 원문: "법 제20조, 시행령 제46조 제2항 제4호, 제5호, 제9호 소정의 부당행위계산 부인 대상이 되지 않는다 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제9호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s8] 원문: "원고가 1998. 7. 1. 계열법인인 △△△ 주식회사(이하 ‘피합병법인’이라 한다)의 자산과 부채를 장부가액으로 흡수합병" -/
  f3 : w.actDate = 19980701
  /-- [s8] 원문: "원고가 1998. 7. 1. 계열법인인 △△△ 주식회사(이하 ‘피합병법인’이라 한다)의 자산과 부채를 장부가액으로 흡수합병" -/
  f4 : w.form = .capital
  /-- [s8] 원문: "계열법인인 △△△ 주식회사" -/
  f5 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "피합병법인의 주주 역시 이 사건 합병으로 인하여 이익분여를 받았다고 볼 수 없으므로" -/
  a1 : ¬ w.benefitToRelated
  /-- [s8] 원문: "이 사건 합병으로 피합병법인이 어떠한 이익을 분여 받았다고 볼 수 없고" -/
  a2 : ¬ Benefit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  apply not_denied_of_not_type
  simp only [TypeMet, hf.f4]
  rintro (h | ⟨_, h⟩)
  · exact ha.a1 h
  · exact ha.a2 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    actDate := 19980701
    form := .capital
    tiesFromTaxpayer := [.groupAffiliate none] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨?_, ?_⟩ <;> constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2003Du15249
