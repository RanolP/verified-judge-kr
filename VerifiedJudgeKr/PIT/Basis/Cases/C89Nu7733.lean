import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1990-03-27 선고 89누7733 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-27_89누7733.md` (sha256 `6e4449eaee032109…`).
문장 대장: `docs/pit96/ledger/89누7733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C89Nu7733

namespace I1

/-!
## 쟁점 89누7733-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "제5호가 규정하는 거래에 해당한다는 원심의 판단은 정당하다고 보아야 할 것이고 이것이 소론과 같이 실지거래가액에 의하여 양도차익을 결정할 수 있는 거래가 아니라고 할 수는 없을 것이며"

이 판결이 스스로 세운 법리로 증명함: directive_one_year
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 1987.8.22. 원심판결의 별지 1 내지 25의 토지를 소외 1 등으로부터 금 535,000,000원에 매수 취득하였다가 같은 해 9.25. 그 중 (1) 내지 (23) 토지를 소외 2 등에게 금 914,085,000원에 양도하고" -/
  f1 : w.acqDate = some 19870822
  /-- [s8] 원문: "원고는 1987.8.22. 원심판결의 별지 1 내지 25의 토지를 소외 1 등으로부터 금 535,000,000원에 매수 취득하였다가 같은 해 9.25. 그 중 (1) 내지 (23) 토지를 소외 2 등에게 금 914,085,000원에 양도하고" -/
  f2 : w.transferDate = some 19870925
  /-- [s8] 원문: "원심판결의 별지 1 내지 25의 토지" -/
  f3 : w.asset = .realty
  /-- [s8] 원문: "소외 1 등으로부터 금 535,000,000원에 매수 취득하였다가" -/
  f4 : w.acqPrice = some 535000000
  /-- [s8] 원문: "그 중 (1) 내지 (23) 토지를 소외 2 등에게 금 914,085,000원에 양도하고 이에 덧붙여 위 (1) 내지 (23) 토지의 통행로로 사용되고 있는 (24), (25) 토지를 위 소외 2 등 매수인에게 무상으로 양도하였다는 것" -/
  f5 : w.transferPrice = some 914085000
  /-- [m1] 원문: "구 소득세법시행령 (1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제170조 제4항" -/
  f6 : w.decreeBefore = some 12767
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none
  /-- [s8] 원문: "그 중 (1) 내지 (23) 토지를 소외 2 등에게 금 914,085,000원에 양도하고" -/
  f8 : ∃ p, w.transferPrice = some p
  /-- [s8] 원문: "원심판결의 별지 1 내지 25의 토지를 소외 1 등으로부터 금 535,000,000원에 매수 취득하였다가" -/
  f9 : ∃ a, w.acqPrice = some a

theorem holding (w : World) (hf : Findings w) : DealGround w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f7, hf.f6]⟩
  exact ⟨.directiveOneYear hB (by simp [DecLacks, Lacks, hf.f2]) ⟨_, hf.f2, by decide⟩ hf.f3
    ⟨_, _, hf.f1, hf.f2, by decide, by decide⟩, fun _ => Or.inl ⟨hf.f8, hf.f9⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19870822
    transferDate := some 19870925
    decreeBefore := some 12767
    transferPrice := some 914085000
    acqPrice := some 535000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C89Nu7733
