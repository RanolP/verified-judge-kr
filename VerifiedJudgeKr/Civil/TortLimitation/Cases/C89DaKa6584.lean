import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1989-09-26 선고 89다카6584 (손해배상(자))

원문: precedent-kr `민사/대법원/대법원_1989-09-26_89다카6584.md` (sha256 `b4a085f553f3eab8…`).
문장 대장: `docs/tort766/ledger/89다카6584.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C89DaKa6584

namespace I1

/-!
## 쟁점 89다카6584-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s23] 원문: "불법행위에 의한 손해배상청구권의 소멸시효의 기산점에 관한 법리를 오해하여 판결결과에 영향을 미친 잘못을 저질렀다 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "1987.5.2. 이 사건 소가 제기되었음이 기록상 명백하므로" -/
  f1 : w.claimDate = some 19870502
  /-- [s23] 원문: "불법행위에 의한 손해배상청구권의 소멸시효의 기산점" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "그의 손해배상청구가 사실상 가능하게 된 상황을 고려하면 동인에 대한 무죄판결이 확정된 때가" -/
  a1 : ∀ k, w.knewOn k → 19861205 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  exact not_short_of_knew w 19870502 hf.f1 (fun k hk => le_addYears_of_le (ha.a1 k hk) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19870502
    knewOn := fun d => d = 19861213 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨?_⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C89DaKa6584
