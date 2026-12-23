import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1994-10-07 선고 94누1142 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-10-07_94누1142.md` (sha256 `223321e4d0b169d2…`).
문장 대장: `docs/pit96/ledger/94누1142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C94Nu1142

namespace I1

/-!
## 쟁점 94누1142-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s10] 원문: "기준시가에 의하여 그 양도차익을 산정하여야 한다는 결론에는 아무런 영향이 없으므로, 이 점 논지도 이유 없다"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 실지거래가액으로 과세했다는 구절이 없다(원심이 기준시가 산정을 명했고 피고가 상고했다는 데서 미루어 짐작할 수 있을 뿐이다). 또 실지거래가액 과세의 Unlawful w에는 신고 사유가 없다는 점(¬ FilingGround w)이 필요한데 원고의 신고·증빙 제출에 관한 구절이 없다. 기준시가 원칙 시기이고 투기성 없는 거래로서 제2호 단서에 따라 제외된다는 점(StdEra w ∧ DealExcluded w)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 이 사건 토지를 1978.4.18. 취득하였다가" -/
  f1 : w.acqDate = some 19780418
  /-- [s8] 원문: "1990.9.30. 소외 삼미주택주식회사 등에게 대금 2,524,800,000원에 양도하면서" -/
  f2 : w.transferDate = some 19900930
  /-- [s8] 원문: "원고는 이 사건 토지를 1978.4.18. 취득하였다가" -/
  f3 : w.asset = .realty
  /-- [s8] 원문: "1990.9.30. 소외 삼미주택주식회사 등에게 대금 2,524,800,000원에 양도하면서" -/
  f4 : w.transferPrice = some 2524800000
  /-- [s8] 원문: "소외 삼미주택주식회사 등에게" -/
  f5 : w.transferredTo = .corporation
  /-- [s8] 원문: "소득세법시행령(1990.12.31. 대통령령 13194호로 개정되기 전의 것, 이하 같다) 제170조 제4항 제2호" -/
  f6 : w.decreeBefore = some 13194
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고의 이 사건 토지 거래가 투기거래에 해당하지 않는다고 보는 이상" -/
  a1 : w.nonSpeculative

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ DealExcluded w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f7, hf.f6]⟩
  exact ⟨hS, hB, by simp [DecHas, Has, hf.f2], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19780418
    transferDate := some 19900930
    transferPrice := some 2524800000
    transferredTo := .corporation
    decreeBefore := some 13194
    nonSpeculative := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C94Nu1142
