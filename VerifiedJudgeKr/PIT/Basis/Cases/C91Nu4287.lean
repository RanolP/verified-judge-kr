import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-11-26 선고 91누4287 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-11-26_91누4287.md` (sha256 `67ade42b4d70bead…`).
문장 대장: `docs/pit96/ledger/91누4287.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C91Nu4287

namespace I1

/-!
## 쟁점 91누4287-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "원고들이 과세표준확정신고기간이 지나기 전에 취득 및 양도 당시의 실지거래가액을 확인할 수 있는 증빙서류를 정부에 제출한 일이 있는지의 여부에 대하여는 전혀 심리판단하지도 아니한 채"

**미증명** (court_undetermined): 대법원은 확정신고기간 전에 실지거래가액을 확인할 수 있는 증빙서류가 제출되었는지, 그 서류로 실지거래가액이 확인되는지를 원심이 심리하지 않았다는 이유로 파기환송했고, 기준시가 과세가 적법한지는 판단하지 않았다(w.docsByFinalDeadline, w.filingConfirmed가 정해지지 않았다). 구 시행령 제170조 제4항 제3호가 적용되는 시기이고 신고가 없었다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1988.4.4.(1989.4.4.의 오기임이 분명함) 소외인에게 위 부동산을 매도하고 소유권이전등기를 경료하여 준 사실" -/
  f1 : w.transferDate = some 19890404
  /-- [s8] 원문: "이 사건 부동산을 금 25,200,000원에 경락받고" -/
  f2 : w.asset = .realty
  /-- [s10] 원문: "피고가 원고 1에 대하여는 1990.2.16.자로 자산양도차익과 세액을 예정결정하였다가 5.18.자로 감액경정하였고, 원고 2에 대하여 1.17.자로 자산양도차익과 세액을 예정결정하자" -/
  f3 : ∃ d, w.assessDate = some d ∧ 19900117 ≤ d ∧ d ≤ 19900518
  /-- [s8] 원문: "피고가 취득가액과 양도가액 모두 기준시가에 의하여 양도차익을 계산한 결과에 따라" -/
  f4 : w.assessed = .standard
  /-- [s11] 원문: "원고들이 법 제95조 또는 법 제100조의 규정에 의한 신고를 하지 않았기 때문에" -/
  f5 : w.prelim = .none
  /-- [s11] 원문: "원고들이 법 제95조 또는 법 제100조의 규정에 의한 신고를 하지 않았기 때문에" -/
  f6 : w.final = .none
  /-- [m1] 원문: "구 소득세법(1989.12.30. 법률 제4163호로 개정되기 전의 것) 제23조 제4항" -/
  f7 : w.lawBefore = some 4163
  /-- [m1] 원문: "구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항 제3호" -/
  f8 : w.decreeBefore = some 12767

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ DecLacks w 14083 19940101 ∧ NoFiling w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f3
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f2⟩
  exact ⟨⟨hS, by simp only [Dec1996Off, hd]; omega⟩, by simp [DecLacks, Lacks, hf.f1], ⟨hf.f5, hf.f6⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19890404
    assessDate := some 19900518
    lawBefore := some 4163
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨19900518, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C91Nu4287
