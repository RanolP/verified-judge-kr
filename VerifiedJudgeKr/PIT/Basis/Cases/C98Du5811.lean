import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2000-06-13 선고 98두5811 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-06-13_98두5811.md` (sha256 `5fc93971944e21c3…`).
문장 대장: `docs/pit96/ledger/98두5811.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du5811

namespace I2

/-!
## 쟁점 98두5811-2 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s12] 원문: "위 국세청 고시에서 정한 양도가액의 기준인 "금 1억 원"에 미치지 않는다고 한 원심의 판단은 정당하고, 거기에 실지거래가액 적용에 관한 법리오해로 인하여 판결 결과에 영향을 미친 위법이 있다고 할 수 없다"

**미증명** (no_facts): 법원은 시행령 제166조 제4항 제2호(부정한 방법의 거래로서 국세청장이 정한 기준에 해당)만 판단해 기준(1억 원)에 미치지 않는다고 했다. Unlawful w를 세우려면 과세관청이 양쪽 모두 실지거래가액으로 산정했다는 것(구절은 양도가액만 말한다), 신고 사유가 없다는 것(¬ FilingGround w: 신고 내용을 말하는 구절은 '원고의 자진신고 납부세액'뿐이다), 제2호 밖의 사유(미등기양도, 단기매매차익 목적의 1년 이내 양도)가 없다는 것이 있어야 하는데 그런 구절이 없다. 그래서 약한 목표 ¬ DealKind w, ¬ DealGround w도 세울 수 없다. 시행령 제166조 제4항이 적용되는 시기이고 국세청장이 정한 기준에 미치지 않는다는 점만 부분 증명했다. 한편 대법원은 기준시가로 정당한 세액을 산정해 초과분만 취소했어야 한다는 이유로 원심을 파기환송했다(s15). 이는 취소 범위의 문제이고 기준에 관한 결론(s12)은 그대로다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989. 5. 29. 소외 주식회사 대화아스콘(이하 '소외 회사'라 한다)에게 이 사건 토지를 매도한 뒤 소외 회사가 1989. 5. 29. 그 대금을 모두 지급한 사실, 원고 등은 1990. 10. 18. 이 사건 토지 중 일부에 관하여 토지거래허가를 받고, 1990. 10. 19. 소외 회사를 위하여 판시와 같이 이 사건 토지 전체에 관하여 소외 조흥은행에 대하여 근저당권을 설정해 준 사실, 이 후 원고 등은 1990. 11. 8. 소외 회사에게 위 토지거래허가를 받은 토지 부분에 관하여 소유권이전등기를 경료해 주었으나" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19890529 ≤ d ∧ d ≤ 19901108
  /-- [s9] 원문: "소외 주식회사 대화아스콘(이하 '소외 회사'라 한다)에게 이 사건 토지를 매도한 뒤" -/
  f2 : w.transferredTo = .corporation
  /-- [s9] 원문: "이 사건 토지를 매도한 뒤" -/
  f3 : w.asset = .realty
  /-- [s17] 원문: "1996. 5. 16. 자 증액경정처분에 의한 양도소득세 총세액" -/
  f4 : w.assessDate = some 19960516
  /-- [s15] 원문: "나머지 부분에 대하여는 실지거래가액을 적용하여 양도가액을 산정한 이 사건 양도소득세 부과처분" -/
  f5 : w.assessed ≠ .standard
  /-- [m1] 원문: "구 소득세법시행령(1996. 12. 31. 대통령령 제15191호로 개정되기 전의 것) 제166조 제4항 제2호" -/
  f6 : w.decreeBefore = some 15191
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제4항 제1호" -/
  f7 : w.lawBefore = some 4803

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 국세청 고시에서 정한 양도가액의 기준인 "금 1억 원"에 미치지 않는다고 한 원심의 판단은 정당하고" -/
  a1 : ¬ w.largeScale

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : EraC w ∧ ¬ w.largeScale := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  refine ⟨⟨⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f3⟩, by simp [Dec1996, hf.f4], by simp only [LawLacks, Lacks, hd]; omega⟩, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19901108
    transferredTo := .corporation
    assessDate := some 19960516
    assessed := .actual
    decreeBefore := some 15191
    lawBefore := some 4803 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19901108, rfl, by decide, by decide⟩, rfl, rfl, rfl, by decide, rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C98Du5811
