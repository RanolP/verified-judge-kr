import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-03-23 선고 92누7887 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-03-23_92누7887.md` (sha256 `9754667ee0e6a397…`).
문장 대장: `docs/pit96/ledger/92누7887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu7887

namespace I3

/-!
## 쟁점 92누7887-3 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s37] 원문: "기준시가에 의하여 양도차익을 산정하여 한 이 사건 과세처분이 적법한 것이라고 판단하였는바, 관계증거 및 기록과 관게법령의 규정내용에 비추어 볼 때, 원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "기준시가에 의하여 양도차익을 산정하여 한 이 사건 과세처분" -/
  f1 : w.assessed = .standard
  /-- [s37] 원문: "원고가 과세표준확정신고기간이 지나기 전에 심사청구를 하면서 이사건 양도자산의 취득 및 양도 당시의 실지거래가액에 관한 증빙서류로 매매계약서들(갑 제4호증의 1, 갑 제5호증)을 첨부하여 제출한 사실은 인정되지만" -/
  f2 : w.docsByFinalDeadline = true
  /-- [m5] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제45조 제1항" -/
  f3 : w.lawBefore = some 4281
  /-- [m6] 원문: "같은법시행령(1989.8.1.대통령령 제12767호로 개정되기 전의 것) 제94조 제5항" -/
  f4 : w.decreeBefore = some 12767
  /-- [s39] 원문: "이 사건 양도자산 중 토지" -/
  f5 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.lawAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "위 각 매매계약서가 모두 정당하게 작성된 문서라고 볼 수 없으므로, 피고가 취득 및 양도 당시의 실지거래가액을 확인할 수 있는 경우에 해당하지 아니한다고 보아" -/
  a1 : ¬ w.filingConfirmed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ FilingGround w := by
  refine not_filing_of_not_confirmed w ?_ ha.a1
  intro h
  have h2 := h.2
  simp [LawHas, Has, hf.f6, hf.f3, hf.f7] at h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .standard
    docsByFinalDeadline := true
    lawBefore := some 4281
    decreeBefore := some 12767 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Basis.Cases.C92Nu7887
