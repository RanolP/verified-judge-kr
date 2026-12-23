import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1992-12-24 선고 92누7290 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-12-24_92누7290.md` (sha256 `5d710ce891bd8bc7…`).
문장 대장: `docs/pit96/ledger/92누7290.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C92Nu7290

namespace I1

/-!
## 쟁점 92누7290-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "이 사건 부동산의 취득 및 양도 당시의 실지거래가액을 확인할 수 있는지의 여부에 관하여 심리판단하였어야 할 것임에도 이에 이르지 아니한 원심판결에는"

**미증명** (court_undetermined): 법원은 기준시가 과세가 적법한지 결론을 내지 않았다. 취득 후 1년 이내 양도(국세청훈령 제980호 제72조 제3항 제5호)에 해당하면 제3호 요건을 못 갖춰도 사실심 변론종결 때까지 낸 자료로 실지거래가액이 확인되면 실지거래가액에 의할 수 있다고 하고, 그 확인 여부를 심리하지 않았다는 이유로 파기환송했다. 실지거래가액(원고 주장 취득 162,000,000원, 양도 165,000,000원)은 인정된 바 없다. 1년 이내 양도로서 거래 유형에 해당하고 신고 사유는 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "1988.7.24. 취득하였다가 1989.7.12. 양도한 사실" -/
  f1 : w.acqDate = some 19880724
  /-- [s7] 원문: "1988.7.24. 취득하였다가 1989.7.12. 양도한 사실" -/
  f2 : w.transferDate = some 19890712
  /-- [s7] 원문: "대 207.9평방미터 및 위 지하층 지상 2층 건물(이하 이 사건 부동산이라고 한다)" -/
  f3 : w.asset = .realty
  /-- [s7] 원문: "자산양도차익예정신고나 과세표준확정신고를 하지 아니함에" -/
  f4 : w.prelim = .none
  /-- [s7] 원문: "자산양도차익예정신고나 과세표준확정신고를 하지 아니함에" -/
  f5 : w.final = .none
  /-- [s7] 원문: "피고가 이 사건 부동산의 취득 및 양도 당시의 기준시가에 의하여 위 양도차익을 산정하고, 이에 따라 이 사건 부과처분을 한 사실" -/
  f6 : w.assessed = .standard
  /-- [s8] 원문: "원고가 위 소득세법시행령 제170조 제4항 제3호 소정의 기간 내에 증빙서류를 제출한 바 없음" -/
  f7 : w.docsByFinalDeadline = false
  /-- [s8] 원문: "소득세법시행령 제170조 제4항 제2호(1989.8.1. 대통령령 제12767호로 개정되기 전의 것, 이하 같다)" -/
  f8 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DealKind w ∧ ¬ FilingGround w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f9, hf.f8]⟩
  refine ⟨.directiveOneYear hB (by simp [DecLacks, Lacks, hf.f2]) ⟨19890712, hf.f2, by decide⟩ hf.f3
    ⟨19880724, 19890712, hf.f1, hf.f2, by decide, by decide⟩, ?_⟩
  exact not_filing_of_unfiled w (by simp [hf.f4]) (by simp [hf.f5]) hf.f7

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19880724
    transferDate := some 19890712
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C92Nu7290
