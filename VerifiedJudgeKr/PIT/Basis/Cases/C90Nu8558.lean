import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-06-11 선고 90누8558 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-11_90누8558.md` (sha256 `05a7e8fec03709f9…`).
문장 대장: `docs/pit96/ledger/90누8558.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu8558

namespace I1

/-!
## 쟁점 90누8558-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "원심의 위와 같은 판단은 정당하고 거기에 소론과 같이 투기거래에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 판결문에 과세관청이 실지거래가액으로 과세했다는 처분 내용 구절이 없어 Unlawful w를 세울 수 없다. 거래 사유 없음(¬ DealKind w)도 세울 수 없다: 법원은 국세청장 지정 거래(제2호)만 배척했고, 취득·양도의 상대방이 누구인지 적은 구절이 없어 법인 등과의 거래 사유(제1호)를 배제하지 못한다. 거래 사유가 있다면 제1호뿐이라는 점(DealKind w → PublicConfirmed w)을 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f2 : w.lawBefore = some 4281
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lawAsOf = none
  /-- [m1] 원문: "구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항" -/
  f4 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none
  /-- [s9] 원문: "원고가 이 사건 토지들을 양도하게 된 경위" -/
  f7 : w.asset = .realty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지거래가 위 훈령조항 제3호의 투기거래 또는 이에 준하여 동조항 제4호에 해당하는 투기거래에 해당한다고 단정하기에 부족하고 달리 이를 인정할 증거가 없다고 하여 이 거래가 투기거래라는 피고의 주장을 배척하였는바, 기록에 비추어 살펴보면 원심의 위와 같은 판단은 정당하고" -/
  a1 : ¬ w.directiveDeal

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : DealKind w → PublicConfirmed w := by
  intro g
  have nH : ¬ DecHas w 12767 19890801 := by simp [DecHas, Has, hf.f1, hf.f4, hf.f5]
  have nC : ¬ EraC w := by
    intro h
    have h2 := h.2.1
    simp [Dec1996, DecHas, Has, hf.f6, hf.f1, hf.f4, hf.f5] at h2
  have nD : ¬ EraD w := by
    intro h
    have h2 := h.2
    simp [LawHas, Has, hf.f1, hf.f2, hf.f3] at h2
  cases g <;> first
    | assumption
    | exact absurd ‹w.directiveDeal› ha.a1
    | exact absurd ‹DecHas w 12767 19890801› nH
    | exact absurd ‹EraC w› nC
    | exact absurd ‹EraD w› nD
    | (obtain ⟨t, ht, _⟩ := ‹∃ t, w.transferDate = some t ∧ 19870126 ≤ t›; simp [hf.f1] at ht)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 12767 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누8558-2 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s13] 원문: "이 경우에는 위 확정신고기간 경과 후에 실지의 양도가액이 확인되었다 하더라도 실지거래가액으로 양도차익을 계산할 수 없고 기준시가에 의하여 양도차익을 계산하여야 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f2 : w.lawBefore = some 4281
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.lawAsOf = none
  /-- [m1] 원문: "구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항" -/
  f4 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.decreeAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none
  /-- [s13] 원문: "원고는 이 사건 오금동 소재 토지에 관한 양도차익예정신고를 하면서" -/
  f7 : w.asset = .realty
  /-- [s13] 원문: "양도차익예정신고를 하면서 취득시와 양도시의 실지거래가액에 관한 증빙서류를 제출한 바는 있으나" -/
  f8 : w.docsByFinalDeadline = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "그 중 양도가액에 관한 증빙서류는 허위로 작성된 것이어서 이것으로서는 실지의 양도가액을 확인할 수 없다는 것이고 그외 원고가 과세표준확정신고시까지 실지의 양도가액을 확인할 수 있는 증빙서류를 제출하였다는 자료는 기록상 보이지 아니하므로" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FilingGround w := by
  refine not_filing_of_not_confirmed w ?_ ha.a1
  intro h
  have h2 := h.2
  simp [LawHas, Has, hf.f1, hf.f2, hf.f3] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4281
    decreeBefore := some 12767
    docsByFinalDeadline := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C90Nu8558
