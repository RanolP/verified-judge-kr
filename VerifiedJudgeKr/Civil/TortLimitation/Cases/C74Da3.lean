import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1974-07-26 선고 74다3 (손해배상)

원문: precedent-kr `민사/대법원/대법원_1974-07-26_74다3.md` (sha256 `52dcf8c286d7210a…`).
문장 대장: `docs/tort766/ledger/74다3.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C74Da3

namespace I2

/-!
## 쟁점 74다3-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s11] 원문: "아직 소멸시효가 완성되지 아니하였다고 판단한 원심은 소멸시효의 기산점에 관한 법리오해의 잘못이 있다 할 것이니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들의 피고에 대한 손해배상청구권의 소멸시효는 피고의 불법행위가 있은 날부터 기산하여" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "직접 피고 나라에 청구할 수 있다" -/
  f2 : w.debtor = .state
  /-- [s11] 원문: "1963.1.21 제5.11 각 부동산에 대한 1961.5.6을 기준으로 하더라도 예산회계법에 정한 5년의 시효기간 경과후에 본소가 제기되었음이 분명한 바" -/
  f3 : ∃ c, w.claimDate = some c ∧ addYears 19630121 5 < c

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "소유권이전등기가 완료된 원판결 첨부 목록 제3부동산에 대한 1963.1.21 제5.11 각 부동산에 대한 1961.5.6을 기준으로 하더라도" -/
  a1 : ∃ t, w.tortOn t ∧ t ≤ 19630121

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨c, hc, h⟩ := hf.f3
  obtain ⟨t, ht, hle⟩ := ha.a1
  refine lapsed_of_long w (long_lapsed_intro w t c hf.f1 ht hc ?_)
  rw [longYears_of_public_debtor w (by simp [hf.f2])]
  exact addYears_lt_of_le hle h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    debtor := .state
    claimDate := some 19700101
    tortOn := fun d => d = 19630121 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨19700101, rfl, by decide⟩⟩, ⟨⟨19630121, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C74Da3
