import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1995-11-14 선고 95다30352 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1995-11-14_95다30352.md` (sha256 `82db61e4a66e1cce…`).
문장 대장: `docs/tort766/ledger/95다30352.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C95Da30352

namespace I1

/-!
## 쟁점 95다30352-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s9] 원문: "같은 취지로 판단한 원심판결에 논하는 바와 같이 소멸시효의 기산점에 관한 법리를 오해한 위법이 있다고 볼 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 소 제기시로부터 역산하여 3년이 되는 같은 해 12. 5.까지" -/
  f1 : w.claimDate = some 19911205

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "1988. 10.말경 위 학교에 감사반을 파견한 사실이 있으며(학생들과 교사들의 항의로 철수한 것으로 보여짐), 학교 교사들이 같은 해 11. 7. 피고를 검찰에 고발하였고, 정관과 법인등기부에 원고 법인의 이사장으로 등재되어 있으나 실제로는 이사장으로서의 직무를 전혀 수행한 바 없는 소외인이 같은 해 11. 8.자로 이사장직에서 사임한 사실이 있다고 하더라도, 위와 같은 사실들만으로는 원고 법인의 이사장이 이 사건 소 제기시로부터 역산하여 3년이 되는 같은 해 12. 5.까지 피고가 원고 법인의 공금을 횡령하였다는 사실을 구체적이고 현실적으로 인식하였다고는 볼 수 없을 것이므로" -/
  a1 : ∀ k, w.knewOn k → 19881205 < k

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ShortLapsed w := by
  refine not_short_of_knew w 19911205 hf.f1 ?_
  intro k hk
  exact le_addYears_of_le (Nat.le_of_lt (ha.a1 k hk)) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19911205 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C95Da30352
