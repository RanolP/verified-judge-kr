import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2020-12-10 선고 2020다205455 (손해배상(국))

원문: precedent-kr `민사/대법원/대법원_2020-12-10_2020다205455.md` (sha256 `f7c3ca4d20413584…`).
문장 대장: `docs/tort766/ledger/2020다205455.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2020Da205455

namespace I2

/-!
## 쟁점 2020다205455-2 — 검증용(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s20] 원문: "민법 제766조 제1항의 단기소멸시효는 완성되지 않았다고 볼 수 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 소는 2013. 6. 18. 제기된 사실" -/
  f1 : w.claimDate = some 20130618

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "이 사건 진실규명결정통지서가 원고들에게 송달된 때가 불명확하더라도 적어도 그 결정일부터 3년 이내에 이 사건 소가 제기되었음은 분명하므로" -/
  a1 : ∀ k, w.knewOn k → 20100630 ≤ k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  exact not_short_of_knew w 20130618 hf.f1 (fun k hk => le_addYears_of_le (ha.a1 k hk) (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20130618
    knewOn := fun d => d = 20100701 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨fun k (hk : k = 20100701) => by subst hk; decide⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2020Da205455
