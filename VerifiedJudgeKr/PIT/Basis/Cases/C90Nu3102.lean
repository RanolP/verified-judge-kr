import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-08-24 선고 90누3102 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-08-24_90누3102.md` (sha256 `0e68821bc3bafa2f…`).
문장 대장: `docs/pit96/ledger/90누3102.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu3102

namespace I1

/-!
## 쟁점 90누3102-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s10] 원문: "위 국세청훈령 제72조 제3항 제8호가 유효한 것임을 전제로 피고의 과세처분이 적법한 것이라고 판단한 원심판결에는 양도차익의 계산에 관한 법리를 오해한 위법이 있다고 하지 않을 수 없고"

**미증명** (rule_gap): 법원은 과세관청이 근거로 삼은 재산제세조사사무처리규정 제72조 제3항 제8호(공정과세위원회 자문을 거쳐 투기거래로 인정한 때)가 조세법률주의에 위배되어 무효라는 이유로 실지거래가액 과세를 적법하다고 본 원심을 파기했다. 규칙에는 제8호가 무효라는 법리가 없다(rules_notes.md). Unlawful w에는 ¬ DealGround w가 필요한데, 판결문은 제8호 말고 다른 거래 사유(법인 등과의 거래, 1년 이내 양도)가 없다는 사실도 신고 사유가 없다는 사실도 적지 않았다. 1983~1995년 시기이고 제12767호 개정 전 시행령이 적용된다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 1988년에 토지를 양도함으로 인하여 발생한 소득에 관하여" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19880101 ≤ d ∧ d ≤ 19881231
  /-- [s9] 원문: "원고가 1988년에 토지를 양도함으로" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "실지거래가액에 의한 취득과액과 양도가액에 의하여 양도차익을 계산하여 원고에게 양도소득세 및 이에 따른 방위세를 부담하는 이 사건 과세처분을 한 사실" -/
  f3 : w.assessed = .actual
  /-- [s9] 원문: "1989.8.1. 대통령령 제12767호로 개정되기 전의 소득세법시행령 제170조 제4항 제2호" -/
  f4 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ DecLacks w 12767 19890801 := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  exact ⟨⟨hS, by simp [Dec1996Off, Lacks, hf.f5, hf.f4]⟩, by simp only [DecLacks, Lacks, hd]; omega⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19880601
    assessed := .actual
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누3102-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s13] 원문: "피고가 위 국세청훈령 제72조 제3항 제5호에 따라서 원고의 위 토지거래를 투기거래로 인정한 것도 정당한 것으로 수긍이 된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1985년과 1986년에 양도한 각 토지" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19850101 ≤ d ∧ d ≤ 19861231
  /-- [s12] 원문: "1985년과 1986년에 양도한 각 토지" -/
  f2 : w.asset = .realty
  /-- [s12] 원문: "조사결과에 따라 확인된 취득당시 및 양도당시의 실지거래가액에 의하여 양도차익을 계산하여 원고에게 양도소득세 및 이에 따른 방위세를 부과하는 과세처분을 한 사실" -/
  f3 : w.assessed = .actual
  /-- [s13] 원문: "이 사건 양도자산의 취득당시 및 양도당시의 실지거래가액의 액수를 인정한 원심의 사실인정 과정에 소론과 같이 체증법칙을 위반한 위법이 있다고 볼 수 없을" -/
  f4 : ∃ p, w.transferPrice = some p
  /-- [s13] 원문: "이 사건 양도자산의 취득당시 및 양도당시의 실지거래가액의 액수를 인정한 원심의 사실인정 과정에 소론과 같이 체증법칙을 위반한 위법이 있다고 볼 수 없을" -/
  f5 : ∃ a, w.acqPrice = some a
  /-- [s9] 원문: "1989.8.1. 대통령령 제12767호로 개정되기 전의 소득세법시행령 제170조 제4항 제2호" -/
  f6 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none
  /-- [s12] 원문: "원고가 1983년부터 1986년 사이에 취득하였다가" -/
  f8 : ∃ a, w.acqDate = some a ∧ 19830101 ≤ a ∧ a ≤ 19861231

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고가 위 국세청훈령 제72조 제3항 제5호에 따라서 원고의 위 토지거래를 투기거래로 인정한 것도 정당한 것으로 수긍이 된다" -/
  a1 : w.directiveDeal

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f7, hf.f6]⟩
  simp only [Lawful, hf.f3]
  refine Or.inr (Or.inr ⟨hS, Or.inr ⟨⟨.directive hB (by simp only [DecLacks, Lacks, hd]; omega) ha.a1, fun _ => ⟨hf.f4, hf.f5⟩⟩, ?_⟩⟩)
  intro ⟨_, h, _⟩
  simp only [DecHas, Has, hd] at h
  omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19850601
    acqDate := some 19830601
    assessed := .actual
    transferPrice := some 2
    acqPrice := some 1
    decreeBefore := some 12767
    directiveDeal := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C90Nu3102
