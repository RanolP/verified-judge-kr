import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2000-04-21 선고 98두2461 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-04-21_98두2461.md` (sha256 `1a514128f66402e5…`).
문장 대장: `docs/pit96/ledger/98두2461.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C98Du2461

namespace I1

/-!
## 쟁점 98두2461-1 — 보정용

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "원심의 위와 같은 사실인정 및 판단은 정당한 것으로 수긍이 가고, 거기에 상고이유로 주장하는 바와 같은 거래의 투기성에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 실지거래가액으로 과세했다는 구절이 없다(원심이 '실지거래가액의 적용대상에서 제외된다'고 판단했다는 데서 미루어 짐작할 수 있을 뿐이다). 실지거래가액 과세가 위법하려면 신고 사유도 없어야 하는데(¬ FilingGround w) 신고 내용을 말하는 구절도 없다. 건물의 취득일(준공일 1990. 12. 5.을 취득일로 볼지)은 법적 평가가 끼어 옮기지 않았다. 기준시가 원칙 시기이고 구 시행령 제170조 제4항 제2호 단서에 따라 투기성 없는 거래로 제외된다는 점(DealExcluded w)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1991. 7. 27. 이 사건 토지 및 건물과 관광호텔 숙박업 허가, 부대시설 및 비품 일체를 소외인에게 대금 2,100,000,000원에 매도하면서" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19910727 ≤ d ∧ d ≤ 19911231
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제170조 제4항 제2호 (다)목, (마)목" -/
  f2 : w.decreeBefore = some 14467
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항 제1호" -/
  f3 : w.lawBefore = some 4661
  /-- [s9] 원문: "이 사건 건물의 취득 및 양도는" -/
  f4 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 건물의 취득 및 양도는 지극히 정상적인 경제행위로서 투기성이 없다고 인정되므로" -/
  a1 : w.nonSpeculative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ DealExcluded w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f4⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f5, hf.f2]⟩
  exact ⟨hS, hB, by simp only [DecHas, Has, hd]; omega, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19910727
    decreeBefore := some 14467
    lawBefore := some 4661
    nonSpeculative := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19910727, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C98Du2461
