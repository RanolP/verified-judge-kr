import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2026-06-24 선고 2024두34641 (법인세부과처분및소득금액변동통지처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-06-24_2024두34641.md` (sha256 `753305428b221008…`).
원심: 서울고등법원 2024-01-16 선고 2023누42456, precedent-kr `세무/하급심/서울고등법원_2024-01-16_2023누42456.md` (sha256 `744787d9d88b78a6…`).
제1심: 서울행정법원 2023-04-20 선고 2021구합76378, precedent-kr `세무/하급심/서울행정법원_2023-04-20_2021구합76378.md` (sha256 `4c40f10bcff74595…`).
문장 대장: `docs/cit52/ledger/2024두34641.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2024Du34641

namespace I3

/-!
## 쟁점 2024두34641-3 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s24] 원문: "원심의 위와 같은 판단에 무수익 자산의 매입 등의 해석에 관한 법리를 오해하거나 필요한 심리를 다하지 아니한 잘못이 없다"

**미증명** (no_facts): 법원은 제88조 제1항 제2호(무수익 자산)만 판단했다. 규칙의 매입 유형은 고가매입(제1호)도 포함하는데, 하급심에서 매입가액(주당 88,114원)은 찾았으나 시가(비교 거래가격·감정가액·보충적 평가액)를 말하는 구절은 대법원·원심·제1심 어디에도 없어 고가매입이 아니라는 점을 끌어낼 수 없다. 경제적 합리성에 관한 법원의 판단 구절도 없다(b25는 원고 주장). 특수관계는 제1심 인정사실(주주의 배우자)에서 끌어냈으나 결론(부인하지 않음)에는 도움이 되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2018. 12. 24. 법률 제16008호로 개정되기 전의 것) 제52조 제4항" -/
  f1 : w.lawBefore = some 16008
  /-- [m1] 원문: "구 법인세법 시행령(2019. 2. 12. 대통령령 제29529호로 개정되기 전의 것) 제88조 제1항 제2호" -/
  f2 : w.decreeBefore = some 29529
  /-- [s26] 원문: "원고가 취득한 소외 회사 주식의 매입대금" -/
  f3 : w.form = .purchase
  /-- [제1심 서울행정법원 2023-04-20 선고 2021구합76378 · b34] 원문: "소외 2 (50%)소외 3 (50%)소외 회사 (65.4 %)소외 2 (12.35%)"
  상급심에서 파기·배척되지 않음: 제1심 '처분의 경위'의 다툼 없는 사실(b21)이고, 원심은 제1심의 사실 인정과 판단이 정당하다며 이유를 인용했다(a14~a15, 고친 부분은 a16~a28로 이 사실과 무관). 상고이유는 상법 제342조의2 해석, 동시 취득 인정, 무수익 자산, 업무무관 가지급금뿐이었고(s8~s27) 대법원은 상고를 모두 기각했다. -/
  f4 : ∃ h : Holding, ∃ p, Tie.shareholderRelative h ∈ w.tiesFromTaxpayer ∧ h.permille = some p ∧ 123 ≤ p
  /-- [제1심 서울행정법원 2023-04-20 선고 2021구합76378 · b14] 원문: "주당 양도가액 88,114원"
  상급심에서 파기·배척되지 않음: 제1심 '처분의 경위'의 다툼 없는 사실(b21)이고, 원심은 제1심의 사실 인정과 판단이 정당하다며 이유를 인용했다(a14~a15, 고친 부분은 a16~a28로 이 사실과 무관). 상고이유는 상법 제342조의2 해석, 동시 취득 인정, 무수익 자산, 업무무관 가지급금뿐이었고(s8~s27) 대법원은 상고를 모두 기각했다. -/
  f5 : w.price = 88114
  /-- [제1심 서울행정법원 2023-04-20 선고 2021구합76378 · b14] 원문: "이 사건 주식 37,430주(지분 37.43%)를 취득하였다"
  상급심에서 파기·배척되지 않음: 제1심 '처분의 경위'의 다툼 없는 사실(b21)이고, 원심은 제1심의 사실 인정과 판단이 정당하다며 이유를 인용했다(a14~a15, 고친 부분은 a16~a28로 이 사실과 무관). 상고이유는 상법 제342조의2 해석, 동시 취득 인정, 무수익 자산, 업무무관 가지급금뿐이었고(s8~s27) 대법원은 상고를 모두 기각했다. -/
  f6 : w.qty = 37430

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고가 취득한 소외 회사 주식은 무수익 자산에 해당하지 않는다" -/
  a1 : ¬ w.noYield

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ (TypeMet w → Above w ∨ Benefit w) := by
  refine ⟨Or.inl ?_, ?_⟩
  · obtain ⟨h, p, hm, hp, hge⟩ := hf.f4
    refine ⟨.shareholderRelative h, hm, Or.inr (Or.inr ?_)⟩
    simp only [hp]
    omega
  · intro h
    simp only [TypeMet, hf.f3] at h
    exact h.imp_right (fun h => h.resolve_left ha.a1)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16008
    decreeBefore := some 29529
    form := .purchase
    tiesFromTaxpayer := [.shareholderRelative { permille := some 500 }]
    price := 88114
    qty := 37430 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨{ permille := some 500 }, 500, by simp [model, World.base], rfl, by decide⟩, rfl, rfl⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2024Du34641
