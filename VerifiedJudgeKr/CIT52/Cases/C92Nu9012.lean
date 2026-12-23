import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1993-05-27 선고 92누9012 (법인세등록부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-05-27_92누9012.md` (sha256 `951c91c06169389c…`).
문장 대장: `docs/cit52/ledger/92누9012.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C92Nu9012

namespace I1

/-!
## 쟁점 92누9012-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "이는 경제적으로 합리성을 결여한 행위로서 원고들 법인의 조세부담을 부당하게 감소시키는 행위라고 보아야 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "정상배당의 경우 원고들이 그 소유주식비율에 따라 응당 배당받았을 주식 78,320(76,120 + 2,200)주를 그 소유주식비율보다 초과 배당받은 금 48,400,000원(440,000,000 - 391,600,000)에 양도한 셈이 되어" -/
  f3 : w.form = .transfer
  /-- [s9] 원문: "소외 회사는 1988.3.19. 1987. 사업년도에 관한 정기주주총회에서 전주주의 찬성으로" -/
  f4 : w.actDate = 19880319
  /-- [s12] 원문: "그 1주당 양도가액을 산정하면 금 618원 정도에 불과하고" -/
  f5 : w.price = 618
  /-- [s9] 원문: "소외 회사의 주식은 증권거래소에 상장되지 아니한 주식으로서" -/
  f6 : w.asset = .unlistedShare
  /-- [s9] 원문: "구 상속세법시행령 제5조 제5항 제1호 나목(1988.12.31.대통령령 제12567호로 개정되기 전의 것)에 따라 평가한 1주당 평가액은 금 27,540원인데" -/
  f7 : w.supplementary = some 27540

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "소외 1, 소외 2, 소외 3, 소외 4가 원고 화천기공과 법인세법시행령 제46조 제1항 제1호 소정의 특수관계에 있고" -/
  a1 : Related w
  /-- [s12] 원문: "이 사건 주식의 1주당 평가액인 금 27,540원에는 물론 액면가액인 금 5,000원에도 못미치는 현저하게 낮은 가액임을 알 수 있는바" -/
  a2 : Below w
  /-- [s9] 원문: "피고가 같은 규정에 따라 위 주식의 시가를 산정한 것도 정당하다" -/
  a3 : w.supplementaryLawful
  /-- [s12] 원문: "경제적으로 합리성을 결여한 행위" -/
  a4 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨ha.a1, ?_, ha.a4⟩
  simp only [TypeMet, hf.f3]
  exact ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    actDate := 19880319
    price := 618
    asset := .unlistedShare
    supplementary := some 27540
    tiesFromTaxpayer := [.officerOrEmployee]
    supplementaryLawful := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ⟨27540, .supplementary 27540 (by simp [ComparableOk, model, World.base]) (Or.inl rfl) rfl (by simp [model, World.base]), by simp [model, World.base], Or.inl (Or.inr (by simp [model, World.base]))⟩, by simp [model, World.base], by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C92Nu9012
