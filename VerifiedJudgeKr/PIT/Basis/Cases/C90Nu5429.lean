import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-10-23 선고 90누5429 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-23_90누5429.md` (sha256 `a0a2dcd48d04f6fc…`).
문장 대장: `docs/pit96/ledger/90누5429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu5429

namespace I1

/-!
## 쟁점 90누5429-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s8] 원문: "과세표준확정신고기간만료 전에 실지거래가액을 확인할 수 있는 증빙서류를 제출한 이상 과세표준확정신고를 하지 아니하였다고 하여도 실지거래가액에 의하여 취득가액과 양도가액을 산정하여야 할 것이므로"

**미증명** (no_facts): Unlawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데, 판결문에 피고가 기준시가로 과세했다는 구절이 없다(원심이 실지거래가액 산정을 명했다는 데서 미루어 짐작할 수 있을 뿐이다). 기준시가 원칙 시기이고 구 시행령 제170조 제4항 제3호의 신고 사유를 갖췄다는 점은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 부동산을 1988.1.경 소외 2에게 매도하고" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19880101 ≤ d ∧ d ≤ 19881231
  /-- [s8] 원문: "구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f2 : w.decreeBefore = some 12767
  /-- [s8] 원문: "양도차익예정신고를 하지 아니 하였으나" -/
  f3 : w.prelim = .none
  /-- [s8] 원문: "그 과세표준확정신고기간만료 전에 이 사건 토지의 취득 및 양도당시의 실지거래가액을 확인할 수 있는 증빙서류를 과세당국에 제출하였으므로" -/
  f4 : w.docsByFinalDeadline = true
  /-- [s8] 원문: "이 사건 토지의 취득 및 양도당시" -/
  f5 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원심이 원고가 제출한 거래사실확인서, 매매계약서 등 증빙서류를 실지거래가액을 확인할 수 있는 증빙서류라고 판단한 조치에 수긍이 가고" -/
  a1 : w.filingConfirmed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : StdEra w ∧ (¬ Unprovable w → FilingGround w) := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f5⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f6, hf.f2]⟩
  exact ⟨hS, fun hU => .docs hB (by simp only [DecLacks, Lacks, hd]; omega) hf.f4 ⟨ha.a1, hU⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19880115
    decreeBefore := some 12767
    docsByFinalDeadline := true
    filingConfirmed := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨⟨19880115, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu5429
