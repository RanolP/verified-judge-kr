import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1996-08-23 선고 95다33450 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1996-08-23_95다33450.md` (sha256 `0c0aa2b991d952b0…`).
문장 대장: `docs/tort766/ledger/95다33450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C95Da33450

namespace I1

/-!
## 쟁점 95다33450-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s42] 원문: "원심이 이 사건 사고발생시부터 원고의 손해배상청구권의 소멸시효가 진행된다고 본 것은 소멸시효 기산점에 관한 법리를 오해하여 판결에 영향을 미친 위법을 저질렀다고 하겠다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "1994. 8. 6.에 이 사건 소가 제기된" -/
  f1 : w.claimDate = some 19940806

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "모용근의 위증에 대한 유죄판결이 확정된 때에야 비로소 사실상 가능하게 되었다고 보아야 할 것이고, 따라서 원고의 이 사건 손해배상청구권은 그 때로부터 시효가 진행된다" -/
  a1 : ∀ k, w.knewOn k → 19940622 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  refine not_short_of_knew w 19940806 hf.f1 ?_
  intro k hk
  exact le_addYears_of_le (ha.a1 k hk) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19940806 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C95Da33450
