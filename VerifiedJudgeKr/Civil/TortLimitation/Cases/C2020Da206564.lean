import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2021-04-29 선고 2020다206564 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2021-04-29_2020다206564.md` (sha256 `ea06a4e08ce50d46…`).
문장 대장: `docs/tort766/ledger/2020다206564.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2020Da206564

namespace I2

/-!
## 쟁점 2020다206564-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s32] 원문: "원고들의 청구에 관하여 단기소멸시효는 완성되지 않았다고 볼 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "원고들은 2018. 5. 30. 이 사건 소를 제기하였다" -/
  f1 : w.claimDate = some 20180530

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "원고 1에 대한 유죄 확정판결이 취소된 이후에야 원고들이 불법행위의 요건사실에 대하여 현실적이고 구체적으로 인식하였다고 봄이 합리적" -/
  a1 : ∀ k, w.knewOn k → 20171208 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  exact not_short_of_knew w 20180530 hf.f1 (fun k hk => le_addYears_of_le (ha.a1 k hk) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20180530
    knewOn := fun d => d = 20171208 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨fun k (hk : k = 20171208) => by subst hk; decide⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2020Da206564
