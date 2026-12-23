import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1992-07-14 선고 92누619 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-14_92누619.md` (sha256 `bb70660d18c8d6e2…`).
문장 대장: `docs/pit96/ledger/92누619.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu619

namespace I1

/-!
## 쟁점 92누619-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s12] 원문: "원고의 이 사건 토지에 관한 거래가 투기성이 없으므로 실지거래가액에 의하여 양도차익을 산정할 것이 아니라고 한 원심의 판단은 정당하고"

**미증명** (no_facts): Unlawful w(실지거래가액 과세)는 StdEra w ∧ ¬ FilingGround w ∧ (¬ DealGround w ∨ DealExcluded w)이다. 투기성 없는 거래로서 제외된다는 점(DealExcluded w)과 시기는 증명되지만, 원고가 예정신고·확정신고를 했는지, 실지거래가액으로 신고했는지, 증빙서류를 냈는지에 관한 구절이 판결문에 전혀 없어 신고 사유가 없다는 점(¬ FilingGround w)을 끌어낼 수 없다. StdEra w ∧ DealExcluded w를 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 1985.1.10. 이 사건 토지를 소외 영창산업주식회사로부터 대금 862,500,000원에 취득하였다가" -/
  f1 : w.acqDate = some 19850110
  /-- [s8] 원문: "1990.3.6. 소외 금성가족주택조합 등 4인에게 대금 2,305,200,000원에 양도하고도" -/
  f2 : w.transferDate = some 19900306
  /-- [s8] 원문: "이 사건 토지를 소외 영창산업주식회사로부터 대금 862,500,000원에 취득하였다가" -/
  f3 : w.asset = .realty
  /-- [s8] 원문: "이 사건 토지를 소외 영창산업주식회사로부터 대금 862,500,000원에 취득하였다가" -/
  f4 : w.acqPrice = some 862500000
  /-- [s8] 원문: "소외 금성가족주택조합 등 4인에게 대금 2,305,200,000원에 양도하고도" -/
  f5 : w.transferPrice = some 2305200000
  /-- [s8] 원문: "소득세법시행령(1989. 8. 1. 대통령령 제12767호로 개정된 것) 제170조 제4항 제2호 (마)목" -/
  f6 : w.decreeAsOf = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none
  /-- [s8] 원문: "실지거래가액에 의하여 양도차익을 산정하여 부과한 이 사건 부과처분" -/
  f8 : w.assessed = .actual
  /-- [s8] 원문: "이 사건 토지를 소외 영창산업주식회사로부터 대금 862,500,000원에 취득하였다가" -/
  f9 : w.acquiredFrom = .corporation

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고의 이 사건 토지에 관한 거래가 투기성이 없으므로" -/
  a1 : w.nonSpeculative
  /-- [s11] 원문: "원고가 이 사건 토지를 양도함에 있어 그 매매대금을 다르게 한 허위의 매매계약서를 작성한 바 있다 하더라도" -/
  a2 : w.unfairMeans

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ DealExcluded w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  exact ⟨hS, ⟨hS, by simp [Dec1996Off, Lacks, hf.f7, hf.f6]⟩, by simp [DecHas, Has, hf.f2], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19850110
    transferDate := some 19900306
    acqPrice := some 862500000
    transferPrice := some 2305200000
    decreeAsOf := some 12767
    assessed := .actual
    acquiredFrom := .corporation
    nonSpeculative := True
    unfairMeans := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C92Nu619
