import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2005-10-07 선고 2005도4435 (사기·사기미수·부정수표단속법위반·무고·공문서위조·위조공문서행사·사문서위조·위조사문서행사·공정증서원본불실기재·불실기재공정증서원본행사)

원문: precedent-kr `형사/대법원/대법원_2005-10-07_2005도4435.md` (sha256 `99f7e821a562ab84…`).
문장 대장: `docs/badcheck2/ledger/2005도4435.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2005Do4435

namespace I1

/-!
## 쟁점 2005도4435-1 — 검증용(사후 검증)

법원의 결론: 제2조 제4항에 따라 공소를 제기할 수 없다
[s158] 원문: "이 부분 공소를 각 기각한다"

이 판결이 스스로 세운 법리로 증명함: recovery_by_accomplice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s73] 원문: "당좌수표 2장을 발행하여 지급되지 아니하게 하였다는 부분의 공소사실" -/
  f1 : w.charge = .dishonor
  /-- [m2] 원문: "부정수표단속법 제2조 제4항" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s79] 원문: "공소외 22에 의해 회수되었다" -/
  f3 : w.recovery = some .byAccomplice
  /-- [s157] 원문: "공소제기 전에 회수되었고" -/
  f4 : w.recoveryTiming = some .beforeIndictment

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact ⟨⟨Or.inl hf.f1, Or.inl hf.f2⟩, Or.inl ⟨by simp [Recovered, hf.f3], by simp [InTime, hf.f4]⟩⟩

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

namespace I2

/-!
## 쟁점 2005도4435-2 — 검증용(사후 검증)

법원의 결론: 제2조 제4항에 따라 공소를 제기할 수 없다
[s158] 원문: "이 부분 공소를 각 기각한다"

이 판결이 스스로 세운 법리로 증명함: recovered_unnamed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s83] 원문: "당좌수표 7장을 발행하여 지급되지 아니하게 하고" -/
  f1 : w.charge = .dishonor
  /-- [m2] 원문: "부정수표단속법 제2조 제4항" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s83] 원문: "1999. 7. 6. 이미 회수된 사실이 인정되므로" -/
  f3 : w.recoveredOn = some 19990706
  /-- [s157] 원문: "공소제기 전에 회수되었고" -/
  f4 : w.recoveryTiming = some .beforeIndictment
  /-- [s83] 원문: "이미 회수된 사실이 인정되므로" -/
  f5 : w.recovery = some .byUnnamed

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact ⟨⟨Or.inl hf.f1, Or.inl hf.f2⟩, Or.inl ⟨by simp [Recovered, hf.f5], by simp [InTime, hf.f4]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true
    recoveredOn := some 19990706
    recoveryTiming := some .beforeIndictment
    recovery := some .byUnnamed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C2005Do4435
