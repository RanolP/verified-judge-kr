import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1997-02-11 선고 96다1733 (손해배상(공))

원문: precedent-kr `민사/대법원/대법원_1997-02-11_96다1733.md` (sha256 `67a616c654c1ed2f…`).
문장 대장: `docs/tort766/ledger/96다1733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C96Da1733

namespace I2

/-!
## 쟁점 96다1733-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s21] 원문: "이를 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: joint_mining
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 사고로 인한 손해배상청구의 소" -/
  f1 : w.basis = .tort
  /-- [s21] 원문: "당시의 조합원들이던 원고들에 의하여 제기되었으므로" -/
  f2 : w.jointMiningClaim = true
  /-- [s21] 원문: "손해배상청구의 소가 그 시효가 완성되기 이전에 당시의 조합원들이던 원고들에 의하여 제기되었으므로" -/
  f3 : ∃ d, w.holdersSuit = some d
  /-- [s21] 원문: "공동소송참가인들은 그 후 위 조합원의 지위를 취득함으로써" -/
  f4 : w.joinedAfterSuit = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "이 사건 사고로 인한 손해배상청구의 소가 그 시효가 완성되기 이전에" -/
  a1 : ∀ d, w.holdersSuit = some d → Alive w d

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : JointInterrupted w := by
  obtain ⟨d, hd⟩ := hf.f3
  exact ⟨hf.f1, hf.f2, hf.f4, d, hd, ha.a1 d hd⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointMiningClaim := true
    holdersSuit := some 19930101
    joinedAfterSuit := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, rfl⟩, rfl⟩, ⟨fun d _ => alive_of_not_runOut ?_ ?_⟩⟩
  · intro ⟨_, k, hk, _⟩; exact hk
  · intro ⟨_, k, hk, _⟩; exact hk

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C96Da1733
