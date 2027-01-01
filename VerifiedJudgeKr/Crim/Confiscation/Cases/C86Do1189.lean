import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1986-10-14 선고 86도1189 (특정범죄가중처벌등에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1986-10-14_86도1189.md` (sha256 `4e6bdad22552444e…`).
문장 대장: `docs/confisc48/ledger/86도1189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C86Do1189

namespace I1

/-!
## 쟁점 86도1189-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s13] 원문: "피고인이 뇌물인 돈을 소비하여 몰수가 불능하다하여 추징하였음은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.crimeDate = none
  /-- [s11] 원문: "군납시 잘 보아 달라는 명목으로 네 차례에 걸쳐 금 120만원을 받아" -/
  f3 : ∃ a, w.asset = some a ∧ a ≠ .loanPrincipal
  /-- [s11] 원문: "직무에 관하여 뇌물을 수수하였다는 범죄사실을 넉넉히 인정할 수 있고" -/
  f4 : w.link = some .bribeTaken
  /-- [s11] 원문: "뇌물을 수수하였다는 범죄사실을 넉넉히 인정할 수 있고" -/
  f5 : w.crimeFact = some .convicted
  /-- [s13] 원문: "피고인이 뇌물인 돈을 소비하여" -/
  f6 : w.state = some .gone
  /-- [s11] 원문: "뇌물을 수수하였다는 범죄사실" -/
  f7 : w.side = some .taker
  /-- [s13] 원문: "피고인이 뇌물인 돈을 소비하여" -/
  f8 : w.flow = some .toDefendant ∨ w.flow = some .spentOwn ∨ w.flow = some .returnedEquivalent
  /-- [s11] 원문: "금 120만원을 받아" -/
  f9 : w.quantifiable = some true

theorem holding (w : World) (hf : Findings w) : Collectible w := by
  refine ⟨by simp [InForce, hf.f2], ?_, Or.inl hf.f5, Or.inl hf.f6, ?_, hf.f9, ?_, ?_, ?_⟩
  · simp [ObjectOk, NotPrincipal, hf.f1, hf.f4]; exact hf.f3
  · rcases hf.f8 with h | h | h <;> simp [Attributed, TakerKeeps, hf.f1, hf.f7, h]
  · simp [hf.f1]
  · simp [VictimBar, hf.f1]
  · simp [SpecialExcludes, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .tangible
    link := some .bribeTaken
    crimeFact := some .convicted
    state := some .gone
    side := some .taker
    flow := some .returnedEquivalent
    quantifiable := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C86Do1189
