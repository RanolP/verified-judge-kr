import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1992-06-12 선고 91다40146 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1992-06-12_91다40146.md` (sha256 `198b5f40116a764e…`).
문장 대장: `docs/tort766/ledger/91다40146.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C91Da40146

namespace I2

/-!
## 쟁점 91다40146-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s23] 원문: "이와 취지를 달리하여 판단한 원심판결에는 어음의 위조로 인한 손해배상청구에 있어서 단기소멸시효의 기산점에 관한 법리를 오해하여 심리를 다하지 아니한 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "어음의 위조로 인한 손해배상청구에 있어서 단기소멸시효의 기산점" -/
  f1 : w.basis = .tort
  /-- [s21] 원문: "이 사건 소가 제기된 날임이 기록상 명백한 1990.8.20." -/
  f2 : w.claimDate = some 19900820

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고는 늦어도 이 사건 소가 제기된 날임이 기록상 명백한 1990.8.20.부터 3년 이전인 1985.10경에는" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19851031

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k 19900820 hf.f1 hk hf.f2 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19900820
    knewOn := fun d => d = 19851031 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19851031, rfl, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C91Da40146
