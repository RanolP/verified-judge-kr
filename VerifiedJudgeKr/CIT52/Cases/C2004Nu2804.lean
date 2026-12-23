import VerifiedJudgeKr.CIT52.Rules

/-!
# 대전고등법원 2007-06-21 선고 2004누2804 (근로소득세부과처분취소)

원문: precedent-kr `세무/하급심/대전고등법원_2007-06-21_2004누2804.md` (sha256 `290a8e14cfd6141d…`).
문장 대장: `docs/cit52/ledger/2004누2804.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2004Nu2804

namespace I1

/-!
## 쟁점 2004누2804-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s44] 원문: "구 법인세법 제20조의 부당행위계산 부인의 대상이 된다고 보아, 이 사건 매매계약 당시의 시가인 1,930,880,000원을 상회하는 2,015,631,050원과 이 사건 매매대금의 차액을 소외 1에 대한 상여로 소득처분한 후 근로소득세를 부과한 이 사건 처분은 적법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 같다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [s21] 원문: "구 법인세법 시행령(1998. 5. 16. 대통령령 제15797호로 개정되기 전의 것, 이하 같다) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15797
  /-- [s17] 원문: "원고는 1995. 8. 25. 소외 1과 사이에 이 사건 토지에 관한 매매계약을 체결" -/
  f3 : w.form = .purchase
  /-- [s42] 원문: "이 사건 매매계약 당시인 1995. 8. 25." -/
  f4 : w.actDate = 19950825
  /-- [s20] 원문: "이 사건 매매계약에 따른 매매대금을 8,700,000,000원" -/
  f5 : w.price = 8700000000
  /-- [s16] 원문: "원고의 대표이사이자 그 발행주식 총수의 100분의 47 이상을 소유하고 있던 대주주인 소외 1" -/
  f6 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s17] 원문: "이 사건 토지에 관한 매매계약" -/
  f7 : w.asset = .other
  /-- [s42] 원문: "1995. 8. 25.을 가격시점으로 한 감정평가액 1,930,880,000원을 이 사건 각 토지의 이 사건 매매계약 당시의 시가로 본다" -/
  f8 : w.appraisals = [1930880000]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "이 사건 토지의 객관적 교환가치를 인정할 자료가 없는 이상 시가가 불분명한 경우에 해당하므로" -/
  a1 : ∀ c, ¬ ComparableOk w c
  /-- [s38] 원문: "이 사건 매매계약은 정상적인 경제인의 합리적인 거래형식이 아닌 비정상적인 행위에 해당한다" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨Or.inl ⟨.officerOrEmployee, hf.f6, by simp [TieQualifies]⟩, ?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  refine Or.inl ⟨1930880000, .appraisal 1930880000 ha.a1 (by simp [AppraisalAllowed, hf.f7]) hf.f8, by simp [hf.f5], ?_⟩
  simp [GapOk, ThresholdOff, decreeLacks, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15797
    form := .purchase
    actDate := 19950825
    price := 8700000000
    tiesFromTaxpayer := [.officerOrEmployee]
    appraisals := [1930880000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, by simp [model], rfl, rfl⟩, ⟨?_, ?_⟩⟩
  · intro c hc
    simp [ComparableOk, model, World.base] at hc
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2004Nu2804
