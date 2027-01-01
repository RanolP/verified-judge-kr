import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1994-03-22 선고 93도3473 (부정수표단속법위반,사기)

원문: precedent-kr `형사/대법원/대법원_1994-03-22_93도3473.md` (sha256 `4ac17dae07b7f58a…`).
문장 대장: `docs/badcheck2/ledger/93도3473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C93Do3473

namespace I1

/-!
## 쟁점 93도3473-1 — 보정용

법원의 결론: 제2조 제4항에 따라 공소를 제기할 수 없다
[s14] 원문: "공소기각의 선고를 하여야 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: bar_pending, recovered_unnamed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고인이 발행하여 무거래 등으로 지급되지 아니하게 하였다는 이 사건 각 수표" -/
  f1 : w.charge = .dishonor ∨ w.charge = .negligent
  /-- [s10] 원문: "1993.12.10. 신설되어 그날부터 시행된" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s14] 원문: "회수된 것으로 보이는 바" -/
  f3 : w.recovery = some .byUnnamed
  /-- [s14] 원문: "이 사건 공소제기 후 제1심판결 선고 전에" -/
  f4 : w.recoveryTiming = some .beforeFirstJudgment

theorem holding (w : World) (hf : Findings w) : Barred w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inl ⟨by simp [Recovered, hf.f3], by simp [InTime, hf.f4]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true
    recovery := some .byUnnamed
    recoveryTiming := some .beforeFirstJudgment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C93Do3473
