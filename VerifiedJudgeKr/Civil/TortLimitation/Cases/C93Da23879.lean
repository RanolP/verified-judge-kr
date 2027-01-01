import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1993-08-27 선고 93다23879 (손해배상(산))

원문: precedent-kr `민사/대법원/대법원_1993-08-27_93다23879.md` (sha256 `0ca5d78b9b83a6e8…`).
문장 대장: `docs/tort766/ledger/93다23879.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C93Da23879

namespace I1

/-!
## 쟁점 93다23879-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s10] 원문: "원심의 판단은 옳고, 논지는 받아들일 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "과실로 발생하였으니, 피고 회사는 위 근로자와 소외인의 사용자로서 원고들이 이 사건 사고로 입은 손해를 배상할 책임이 있다고 설시한 다음" -/
  f1 : w.basis = .tort
  /-- [s8] 원문: "원고들은 위 사고일로부터 3년이 지난 후에야 이 사건 소를 제기하였음이 기록상 명백하므로" -/
  f2 : ∃ t c, w.actDate = some t ∧ w.claimDate = some c ∧ addYears t 3 < c

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고들은 위 사고 발생 당시 이 사건 사고로 인한 손해발생사실 및 그 가해자 즉, 손해배상청구의 상대방으로 될 자가 피고 회사라는 사실을 구체적으로 인식하였다고 보이는바" -/
  a1 : ∀ t, w.actDate = some t → w.knewOn t

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lapsed w := by
  obtain ⟨t, c, ht, hc, hlt⟩ := hf.f2
  exact lapsed_of_short w (short_lapsed_intro w t c hf.f1 (ha.a1 t ht) hc hlt)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19920101
    actDate := some 19880912
    knewOn := fun d => d = 19880912 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, ⟨19880912, 19920101, rfl, rfl, by decide⟩⟩, ⟨fun t ht => (Option.some.inj ht).symm⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C93Da23879
