import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-05-13 선고 2007두14978 (근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-05-13_2007두14978.md` (sha256 `cfa53a6fc9168f11…`).
원심: 대전고등법원 2007-06-21 선고 2004누2804, precedent-kr `세무/하급심/대전고등법원_2007-06-21_2004누2804.md` (sha256 `290a8e14cfd6141d…`).
문장 대장: `docs/cit52/ledger/2007두14978.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du14978

namespace I1

/-!
## 쟁점 2007두14978-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "위와 같은 원심판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전부 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 5. 16. 대통령령 제15797호로 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15797
  /-- [s9] 원문: "소외 1과 사이에 이 사건 토지에 관한 매매계약을 체결하면서" -/
  f3 : w.form = .purchase
  /-- [s9] 원문: "1995. 8. 25. 소외 1과 사이에 이 사건 토지에 관한 매매계약을 체결하면서" -/
  f4 : w.actDate = 19950825
  /-- [s9] 원문: "매매대금을 그 현황이 대지로 변경된 상태를 기준으로 한 감정평가액 8,700,000,000원으로 확정하고" -/
  f5 : w.price = 8700000000
  /-- [s9] 원문: "대표이사이자 대주주인 소외 1" -/
  f6 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s9] 원문: "대표이사이자 대주주인 소외 1" -/
  f7 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s9] 원문: "이 사건 토지에 관한 매매계약" -/
  f8 : w.asset = .other
  /-- [원심 대전고등법원 2007-06-21 선고 2004누2804 · a42] 원문: "1995. 8. 25.을 가격시점으로 한 감정평가액 1,930,880,000원을 이 사건 각 토지의 이 사건 매매계약 당시의 시가로 본다"
  상급심에서 파기·배척되지 않음: 상고이유 제1점(부당행위계산 부인 법리오해)은 배척되었고(s10), 파기 사유는 익금산입·소득처분 금액 산정의 기준시기뿐이다(s13·s14). 대법원도 s14에서 '매매계약체결일인 1995. 8. 25. 당시 전·답인 상태에서의 시가 1,930,880,000원'이라고 적어 이 감정가액을 계약 당시 시가로 그대로 두었다. -/
  f9 : w.appraisals = [1930880000]
  /-- [원심 대전고등법원 2007-06-21 선고 2004누2804 · a16] 원문: "그 발행주식 총수의 100분의 47 이상을 소유하고 있던 대주주인 소외 1"
  상급심에서 파기·배척되지 않음: 지분율은 원심이 '다툼 없는 사실' 등으로 인정한 기초사실(a16, a24)이다. 상고이유는 부당행위계산 부인 법리오해(제1점, 배척 s10)와 소득처분 금액 산정 기준시기(제2점, 파기 사유 s13·s14)뿐이고 지분율은 다투어지지 않았다. 대법원도 s9에서 '대표이사이자 대주주인 소외 1'이라고 적었으나 그 구절은 지분율 수치까지 말하지는 않으므로 affirmed가 아니라 undisturbed로 적는다. -/
  f10 : ∃ h : Holding, Tie.shareholder h ∈ w.tiesFromTaxpayer ∧ ∃ p, h.permille = some p ∧ 470 ≤ p

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "경제적 합리성이 결여된 비정상적인 행위이므로" -/
  a2 : ¬ w.rational
  /-- [원심 대전고등법원 2007-06-21 선고 2004누2804 · a39] 원문: "이 사건 토지의 객관적 교환가치를 인정할 자료가 없는 이상 시가가 불분명한 경우에 해당하므로"
  상급심에서 파기·배척되지 않음: 상고이유 제1점(부당행위계산 부인 법리오해)은 배척되었고(s10), 파기 사유는 익금산입·소득처분 금액 산정의 기준시기뿐이다(s13·s14). 대법원도 s14에서 '매매계약체결일인 1995. 8. 25. 당시 전·답인 상태에서의 시가 1,930,880,000원'이라고 적어 이 감정가액을 계약 당시 시가로 그대로 두었다. 원심은 a43에서 인근 매매사례를 비교가격으로 삼을 수 없다고 했고 대법원은 이를 문제 삼지 않았다. -/
  a3 : ∀ c, ¬ ComparableOk w c

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  refine ⟨Or.inl ⟨.officerOrEmployee, hf.f6, by simp [TieQualifies]⟩, ?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  refine Or.inl ⟨1930880000, .appraisal 1930880000 ha.a3 (by simp [AppraisalAllowed, hf.f8]) hf.f9, by simp [hf.f5], ?_⟩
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
    tiesFromTaxpayer := [.officerOrEmployee, .shareholder { permille := some 470 }]
    appraisals := [1930880000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, by simp [model], ⟨{ permille := some 470 }, by simp [model]⟩, rfl, rfl, ⟨{ permille := some 470 }, by simp [model], 470, rfl, by decide⟩⟩, ⟨by simp [model, World.base], ?_⟩⟩
  intro c hc
  simp [ComparableOk, model, World.base] at hc

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2007Du14978
