import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2010-10-28 선고 2010두11108 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-10-28_2010두11108.md` (sha256 `57fa5849fe7903ec…`).
문장 대장: `docs/cit67/ledger/2010두11108.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2010Du11108

namespace I2

/-!
## 쟁점 2010두11108-2 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s17] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: representative_strict
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "소외 4가 원고 1 농업회사법인의 법인등기부상 대표이사로 등재된 바 있다거나" -/
  f1 : w.position = some .unregisteredManager

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "주주 등인 임원으로서의 요건을 구비하였다고 볼 증거가 없으므로" -/
  a1 : ¬ w.stakeQualified

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Representative w := by
  simp [Representative, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .unregisteredManager }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2010Du11108
