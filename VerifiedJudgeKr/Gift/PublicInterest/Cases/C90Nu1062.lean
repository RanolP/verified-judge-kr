import VerifiedJudgeKr.Gift.PublicInterest.Rules

/-!
# 대법원 1990-05-25 선고 90누1062 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-05-25_90누1062.md` (sha256 `f0a12c5b194482d4…`).
문장 대장: `docs/gift48/ledger/90누1062.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.PublicInterest.Cases.C90Nu1062

namespace I2

/-!
## 쟁점 90누1062-2 — hold-out(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s13] 원문: "원고들의 이점 상고논지도 받아들일 수 없는 것이다"

이 판결이 스스로 세운 법리로 증명함: actual_performance
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 소유권이전등기절차를 이행하지 아니하였다" -/
  f1 : w.performed = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "법령상 또는 행정상의 정당한 사유로 인하여 그 출연의 이행이 지연되었다고도 볼 수 없어" -/
  a1 : ¬ w.delayForLegalReason

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OldDecedentRoute w := by
  intro h
  rcases h.2.2.1 with hp | hd
  · rw [hf.f1] at hp
    cases hp
  · exact ha.a1 hd

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    performed := some false
    delayForLegalReason := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.PublicInterest.Cases.C90Nu1062
