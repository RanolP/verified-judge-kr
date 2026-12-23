import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1995-11-10 선고 95다32228 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1995-11-10_95다32228.md` (sha256 `df81fdd32465294d…`).
문장 대장: `docs/tort766/ledger/95다32228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C95Da32228

namespace I1

/-!
## 쟁점 95다32228-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s11] 원문: "그 손해배상 청구권이 시효로 소멸되었다고 할 수 없음에도 불구하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소가 제기된 1994.11.9." -/
  f1 : w.claimDate = some 19941109

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 정밀검사 결과가 있은 1991.11.14. 원고가 그 손해 및 가해자를 알았다고 보아야 하고" -/
  a1 : w.knewOn 19911114
  /-- [s9] 원문: "빨라도 위 정밀검사 결과가 있고 나서야 흉추부 압박골절상도 이 사건 사고로 인한 것임을 알게 되었다고 봄이 상당할 것이다" -/
  a2 : ∀ k, w.knewOn k → 19911114 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  refine not_short_of_knew w 19941109 hf.f1 ?_
  intro k hk
  exact le_addYears_of_le (ha.a2 k hk) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19941109
    knewOn := fun d => d = 19911114 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨rfl, ?_⟩⟩
  intro k hk
  simp [model, World.base] at hk
  subst hk
  decide

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C95Da32228
