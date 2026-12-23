import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1998-11-10 선고 98다34126 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1998-11-10_98다34126.md` (sha256 `fe1bd28107a3d248…`).
문장 대장: `docs/tort766/ledger/98다34126.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C98Da34126

namespace I2

/-!
## 쟁점 98다34126-2 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s22] 원문: "자체 감사의 종료시점인 1993. 11. 30.부터 이 사건 손해배상청구권의 단기시효가 진행된다고 봄이 상당할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "1995. 5. 9.에 이 사건 소가 제기되었음이 기록상 명백하여" -/
  f1 : w.claimDate = some 19950509
  /-- [s23] 원문: "불법행위로 인한 손해배상청구권의 단기시효의 기산점에 관한 법리오인의 위법" -/
  f2 : w.basis = .tort

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "자체 감사의 종료시점인 1993. 11. 30.부터 이 사건 손해배상청구권의 단기시효가 진행된다고 봄이 상당할 것이다" -/
  a1 : w.knewOn 19931130
  /-- [s22] 원문: "원고 조합의 감사들은 그 동안 피고들의 비리를 모르고 지내다가" -/
  a2 : ∀ k, w.knewOn k → 19931130 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  refine not_short_of_knew w 19950509 hf.f1 (fun k hk => ?_)
  exact le_addYears_of_le (ha.a2 k hk) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19950509
    knewOn := fun d => d = 19931130 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨rfl, fun k hk => Nat.le_of_eq hk.symm⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C98Da34126
