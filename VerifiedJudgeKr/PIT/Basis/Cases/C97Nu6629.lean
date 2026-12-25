import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1999-02-09 선고 97누6629 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-02-09_97누6629.md` (sha256 `3bf660d59a047e85…`).
문장 대장: `docs/pit96/ledger/97누6629.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C97Nu6629

namespace I1

/-!
## 쟁점 97누6629-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s11] 원문: "원심이 이 사건 부동산의 실지취득가액을 확인할 수 없는 것으로 보아 기준시가에 의하여 양도차익을 산정한 이 사건 과세처분을 유지한 조치는 결과적으로 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1992. 4. 4.경 그의 남편인 소외 1로부터 김해시 (주소 생략) 대 456.4㎡ 및 그 지상건물 975.28㎡(이하 이 사건 부동산이라 한다)를 증여받아 같은 달 10. 이에 따른 소유권이전등기를 마친 다음, 같은 해 9. 9.경 소외 2에게 이 사건 부동산을 대금 513,860,000원에 매도하고 같은 해 10. 20. 이에 따른 소유권이전등기를 마친 사실" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19920101 ≤ d ∧ d ≤ 19921231
  /-- [s9] 원문: "대 456.4㎡ 및 그 지상건물 975.28㎡(이하 이 사건 부동산이라 한다)" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "소외 2에게 이 사건 부동산을 대금 513,860,000원에 매도하고" -/
  f3 : w.transferPrice = some 513860000
  /-- [s13] 원문: "이 사건 부동산의 실지취득가액을 확인할 수 없는 이상" -/
  f4 : w.acqPrice = none
  /-- [s9] 원문: "이 사건 부동산의 양도가액 및 취득가액을 기준시가에 의하여 평가하여 1996. 9. 16. 원고에 대하여 양도소득세 금 59,943,210원(가산세 포함)의 부과처분" -/
  f5 : w.assessed = .standard
  /-- [s9] 원문: "이 사건 부동산의 양도가액 및 취득가액을 기준시가에 의하여 평가하여 1996. 9. 16. 원고에 대하여 양도소득세 금 59,943,210원(가산세 포함)의 부과처분" -/
  f6 : w.assessDate = some 19960916
  /-- [s10] 원문: "원고가 1992. 4. 4. 소외 1과 이혼하면서 위자료와 아들들을 위한 양육비 조로 소외 1로부터 그 소유의 이 사건 부동산을 양도받기로 약정하였으나" -/
  f7 : w.acquiredFrom = .individual
  /-- [m1] 원문: "구 소득세법(1992. 12. 8. 법률 제4520호로 개정되기 전의 것) 제45조 제1항 제1호" -/
  f8 : w.lawBefore = some 4520
  /-- [m1] 원문: "구 소득세법시행령(1992. 12. 31. 대통령령 제13802호로 개정되기 전의 것) 제94조 제1항 제1호" -/
  f9 : w.decreeBefore = some 13802

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "취득 당시의 감정가액을 실지취득가액으로 볼 수도 없으므로" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  simp only [Lawful, hf.f5]
  exact Or.inl ⟨hS, not_filing_of_not_confirmed w (fun hD => by have := hD.2; simp only [LawHas, Has, hd] at this; omega) ha.a1,
    not_public_of_date w d hd (by omega)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19921020
    transferPrice := some 513860000
    assessDate := some 19960916
    lawBefore := some 4520
    decreeBefore := some 13802 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19921020, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C97Nu6629
