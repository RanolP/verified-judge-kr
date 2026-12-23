import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1996-06-25 선고 95누3183 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-06-25_95누3183.md` (sha256 `4b36785f4ccce1f9…`).
문장 대장: `docs/pit96/ledger/95누3183.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C95Nu3183

namespace I1

/-!
## 쟁점 95누3183-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s9] 원문: "원심이 그 판시와 같은 사유를 들어 이 사건 양도차익은 기준시가에 의하여 계산할 경우에 해당한다고 판단하고 말았으니, 원심에는 필경 채증법칙을 위반하여 사실을 오인하거나"

**미증명** (no_facts): Unlawful w(StdEra w ∧ FilingGround w)에는 제출한 증빙서류로 취득·양도 당시의 실지거래가액이 확인된다는 판단(w.filingConfirmed)이 필요하다. 대법원은 '특별한 사정이 없는 한' 매매계약서상의 가액에 의해야 하고 원심이 든 사정만으로 계약서가 실제와 달리 작성되었다고 단정할 수 없다고 했을 뿐, 증빙서류로 실지거래가액이 확인된다고 스스로 판단하지 않고 파기환송했다. 원심의 '취득가액을 확인할 수 없다'는 인정은 파기되어 쓸 수 없다. 기준시가 과세, 시기, 기한 내 증빙 제출까지만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고가 이 사건 부동산을 1988. 2. 16. 취득하여 1989. 2. 8. 양도하고" -/
  f1 : w.acqDate = some 19880216
  /-- [s7] 원문: "원고가 이 사건 부동산을 1988. 2. 16. 취득하여 1989. 2. 8. 양도하고" -/
  f2 : w.transferDate = some 19890208
  /-- [s7] 원문: "원고가 이 사건 부동산을" -/
  f3 : w.asset = .realty
  /-- [s7] 원문: "과세표준확정신고기간 내인 같은 해 12. 19. 취득 및 양도시의 가액이 모두 2억 원으로서 양도차익이 없다고 신고하면서, 실지거래가액에 관한 증빙서류로 매매계약서 2통(갑 제5호증의 1, 2)을 제출하였다고 인정" -/
  f4 : w.prelim = .actual ∨ w.final = .actual
  /-- [s8] 원문: "원고는 이 사건 과세표준신고기간 내에 실지거래가액을 확인할 수 있는 증빙서류로 그 신고내용에 부합하는 매매계약서와 계약상대방의 거래확인서 및 인감증명서를 제출한 사실을 인정할 수 있는바" -/
  f5 : w.docsByFinalDeadline = true
  /-- [s7] 원문: "피고가 기준시가에 의하여 양도차액을 산정하여 부과한 이 사건 처분" -/
  f6 : w.assessed = .standard
  /-- [s9] 원문: "소득세법시행령 제170조 제4항 제3호(1989. 8. 1. 대통령령 제12767호로 개정되기 전의 것)" -/
  f7 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.assessed = .standard ∧ EraB w ∧ DecLacks w 14083 19940101 ∧ w.docsByFinalDeadline = true := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  exact ⟨hf.f6, ⟨hS, by simp [Dec1996Off, Lacks, hf.f8, hf.f7]⟩, by simp [DecLacks, Lacks, hf.f2], hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19880216
    transferDate := some 19890208
    final := .actual
    docsByFinalDeadline := true
    decreeBefore := some 12767 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C95Nu3183
