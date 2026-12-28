import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1994-08-26 선고 94도113 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1994-08-26_94도113.md` (sha256 `12313cb32416215a…`).
문장 대장: `docs/badcheck2/ledger/94도113.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do113

namespace I1

/-!
## 쟁점 94도113-1 — 보정용

법원의 결론: 제2조 제4항에 따라 공소를 제기할 수 없다
[s7] 원문: "위 회수된 각 수표에 관한 각 부정수표단속법위반의 점에 대하여는 공소기각의 선고를 하여야 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: bar_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고인이 발행하여 지급되지 아니하게 하였다는 이 사건 각 수표 4매" -/
  f1 : w.charge = .dishonor ∨ w.charge = .negligent
  /-- [s7] 원문: "1993.12.10. 신설되어 그날부터 시행된 부정수표단속법(법률 제4587호) 제2조 제4항" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s7] 원문: "공소제기 전에 회수된 것으로 보이는바" -/
  f3 : w.recoveryTiming = some .beforeIndictment

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "회수되어 공소기각의 대상이 된 각 부정수표단속법위반의 죄" -/
  a1 : Recovered w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Barred w := by
  exact ⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inl ⟨ha.a1, by simp [InTime, hf.f3]⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .dishonor
    barInForceAtRuling := some true
    recovery := some .byDrawer
    recoveryTiming := some .beforeIndictment }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Recovered]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C94Do113
