import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1999-05-14 선고 99도900 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1999-05-14_99도900.md` (sha256 `f083e27578b6aa46…`).
문장 대장: `docs/badcheck2/ledger/99도900.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C99Do900

namespace I1

/-!
## 쟁점 99도900-1 — 보정용

법원의 결론: 제2조 제4항에 따라 공소를 제기할 수 없다
[s9] 원문: "공소기각의 판결을 선고한 조치는 옳고"

이 판결이 스스로 세운 법리로 증명함: recovery_by_accomplice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "부정수표단속법 제2조 제4항에 관한 법리를 오해한 위법이 있다고 할 수 없다" -/
  f1 : w.charge = .dishonor ∨ w.charge = .negligent
  /-- [s9] 원문: "부정수표단속법 제2조 제4항에 관한 법리를 오해한 위법이 있다고 할 수 없다" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s9] 원문: "공범인 공소외인에 의하여 이미 회수된" -/
  f3 : w.recovery = some .byAccomplice
  /-- [s9] 원문: "이 사건 공소제기 이전에" -/
  f4 : w.recoveryTiming = some .beforeIndictment

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inl ⟨by simp [Recovered, hf.f3], by simp [InTime, hf.f4]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true
    recovery := some .byAccomplice
    recoveryTiming := some .beforeIndictment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C99Do900
