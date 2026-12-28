import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2002-10-11 선고 2002도1228 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2002-10-11_2002도1228.md` (sha256 `64c0a5ccdc3bf89f…`).
문장 대장: `docs/badcheck2/ledger/2002도1228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2002Do1228

namespace I1

/-!
## 쟁점 2002도1228-1 — 보정용

법원의 결론: 제2조 제4항에 따라 공소를 제기할 수 없다
[s9] 원문: "공소기각의 판결을 선고한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: bar_retrial
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "부정수표단속법 제2조 제4항이나" -/
  f1 : w.charge = .dishonor ∨ w.charge = .negligent
  /-- [s9] 원문: "부정수표단속법 제2조 제4항이나" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s9] 원문: "부도수표 전부가 회수된 피고인" -/
  f3 : w.recovery = some .byDrawer ∨ w.recovery = some .byAccomplice
  /-- [s9] 원문: "위 특례법에 의한 재심의 제1심 공판과정에서" -/
  f4 : w.recoveryTiming = some .beforeRetrialJudgment

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inl ⟨hf.f3, by simp [InTime, hf.f4]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true
    recovery := some .byDrawer
    recoveryTiming := some .beforeRetrialJudgment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2002Do1228
