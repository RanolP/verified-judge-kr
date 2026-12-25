import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1992-04-14 선고 92다2011 (손해배상(산))

원문: precedent-kr `민사/대법원/대법원_1992-04-14_92다2011.md` (sha256 `9460ce97938c1fde…`).
문장 대장: `docs/tort766/ledger/92다2011.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C92Da2011

namespace I1

/-!
## 쟁점 92다2011-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s9] 원문: "그로부터 3년이 지난 후인 1989.5.19.에야 제기된 원고의 이 사건 손해배상채권은 시효로 인하여 소멸하였다고 판단하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "불법행위로 인한 손해배상청구권의 소멸시효 기산점에 대한 법리" -/
  f1 : w.basis = .tort
  /-- [s9] 원문: "1989.5.19.에야 제기된" -/
  f2 : w.claimDate = some 19890519

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고는 아무리 늦어도 1986.1.20.에는 원고가 피고의 불법행위로 인하여 이 사건 손해가 발생하였다는 사실을 알았다고 보아야 할 것이라는 원심의 판단도 정당하다" -/
  a1 : ∃ k, w.knewOn k ∧ k ≤ 19860120
  /-- [s12] 원문: "피고가 시효의 이익을 포기하였다고 인정할 수 없다" -/
  a2 : ¬ w.waived

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w ∧ ¬ w.waived := by
  refine ⟨?_, ha.a2⟩
  obtain ⟨k, hk, hle⟩ := ha.a1
  exact lapsed_of_short w (short_lapsed_intro w k 19890519 hf.f1 hk hf.f2 (addYears_lt_of_le hle (by decide)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19890519
    knewOn := fun d => d = 19860120 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨19860120, rfl, by decide⟩, id⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C92Da2011
