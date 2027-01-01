import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2009-12-10 선고 2009도9939 (유가증권변조·변조유가증권행사·부정수표단속법위반·범인도피교사·조세범처벌법위반·사기·무고교사·무고)

원문: precedent-kr `형사/대법원/대법원_2009-12-10_2009도9939.md` (sha256 `af841b40bc77f2b9…`).
문장 대장: `docs/badcheck2/ledger/2009도9939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2009Do9939

namespace I1

/-!
## 쟁점 2009도9939-1 — 검증용(사후 검증)

법원의 결론: 제2조 제4항에 따라 공소를 제기할 수 없다
[s32] 원문: "이 부분에 대한 공소는 기각하였어야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: recovery_by_accomplice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "각 수표를 발행하여 지급되지 아니하게 하였다는" -/
  f1 : w.charge = .dishonor ∨ w.charge = .negligent
  /-- [m6] 원문: "제4항" -/
  f2 : w.barInForceAtRuling = some true
  /-- [s29] 원문: "위 수표 9장을 회수하여" -/
  f3 : w.recovery = some .byAccomplice
  /-- [s31] 원문: "이 사건 제1심판결 선고 전에 이미" -/
  f4 : w.recoveryTiming = some .beforeIndictment ∨ w.recoveryTiming = some .beforeFirstJudgment

theorem holding (w : World) (hf : Findings w) : Barred w := by
  refine ⟨⟨hf.f1, Or.inl hf.f2⟩, Or.inl ⟨by simp [Recovered, hf.f3], ?_⟩⟩
  rcases hf.f4 with h | h <;> simp [InTime, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInForceAtRuling := some true
    recovery := some .byAccomplice
    recoveryTiming := some .beforeFirstJudgment }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2009Do9939
