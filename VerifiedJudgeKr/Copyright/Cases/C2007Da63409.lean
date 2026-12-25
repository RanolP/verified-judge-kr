import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2010-02-11 선고 2007다63409 (저작권침해금지)

원문: precedent-kr `민사/대법원/대법원_2010-02-11_2007다63409.md` (sha256 `85024afb1c796dfe…`).
문장 대장: `docs/copyright/ledger/2007다63409.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2007Da63409

namespace I1

/-!
## 쟁점 2007다63409-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s18] 원문: "‘실황야구’ 캐릭터의 2차적저작물에 해당한다고도 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: compare_creative_only
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "귀여운 이미지의 어린아이 같은 캐릭터들을 표현하는 데에 흔히 사용되었던 것이거나 야구를 소재로 한 게임물의 특성상 필연적으로 유사하게 표현될 수밖에 없는 것" -/
  a1 : w.sharedPartsCommonplace
  /-- [s18] 원문: "얼굴 내 이목구비의 생김새와 표정 및 신발의 구체적인 디자인 등에서 원심 판시와 같은 상당한 차이가 있어" -/
  a2 : w.distinctivePartsDiffer

theorem holding (w : World) (ha : Assessments w) : NotInfringes w .reproduction ∧ NotInfringes w .derivativeWork := by
  exact ⟨.notSimilar (.onlyCommonShared ha.a1 ha.a2), .notSimilar (.onlyCommonShared ha.a1 ha.a2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2007Da63409
