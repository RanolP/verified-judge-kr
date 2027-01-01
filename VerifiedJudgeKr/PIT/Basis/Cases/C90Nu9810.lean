import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1991-06-11 선고 90누9810 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-06-11_90누9810.md` (sha256 `567a78a139a69116…`).
문장 대장: `docs/pit96/ledger/90누9810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C90Nu9810

namespace I1

/-!
## 쟁점 90누9810-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s9] 원문: "원심이 원고에게 투기의 목적이 있었는지의 여부를 심리판단하지 아니하였다고 하여 소론과 같이 심리미진, 판단유탈의 위법이 있다고 할 수 없으므로 논지는 이유 없다"

이 판결이 스스로 세운 법리로 증명함: directive_one_year
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1987.6.10. 소외 2로부터 이 사건 임야를 금 54,237,500원에 취득하였고 원고는 같은 해 6.19. 위 소외 1로부터 이 사건 임야의 3분의 1 지분을 평당 금 8,200원씩에 취득하여 같은 해 12.5. 소외 3에게 금 72,000,000원에 양도한 사실" -/
  f1 : w.acqDate = some 19870619
  /-- [s11] 원문: "1987.6.10. 소외 2로부터 이 사건 임야를 금 54,237,500원에 취득하였고 원고는 같은 해 6.19. 위 소외 1로부터 이 사건 임야의 3분의 1 지분을 평당 금 8,200원씩에 취득하여 같은 해 12.5. 소외 3에게 금 72,000,000원에 양도한 사실" -/
  f2 : w.transferDate = some 19871205
  /-- [s11] 원문: "이 사건 임야의 3분의 1 지분" -/
  f3 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법시행령(1988.8.25. 대통령령 제12509호로 개정되기 전의 것) 제170조 제4항 제2호" -/
  f5 : w.decreeBefore = some 12509
  /-- [m1] 원문: "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것) 제23조 제4항" -/
  f6 : w.lawBefore = some 4281
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.assessDate = none
  /-- [s11] 원문: "같은 해 12.5. 소외 3에게 금 72,000,000원에 양도한 사실" -/
  f8 : ∃ p, w.transferPrice = some p
  /-- [s11] 원문: "이 사건 임야의 3분의 1 지분을 평당 금 8,200원씩에 취득하여" -/
  f9 : ∃ a, w.acqPrice = some a

theorem holding (w : World) (hf : Findings w) : DealGround w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f2], by simp [LawLacks, Lacks, hf.f2], Or.inl hf.f3⟩
  have hB : EraB w := ⟨hS, by simp [Dec1996Off, Lacks, hf.f7, hf.f5]⟩
  exact ⟨.directiveOneYear hB (by simp [DecLacks, Lacks, hf.f2]) ⟨_, hf.f2, by decide⟩ hf.f3
    ⟨_, _, hf.f1, hf.f2, by decide, by decide⟩, fun _ => Or.inl ⟨hf.f8, hf.f9⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := some 19870619
    transferDate := some 19871205
    decreeBefore := some 12509
    lawBefore := some 4281
    transferPrice := some 72000000
    acqPrice := some 8200 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C90Nu9810
