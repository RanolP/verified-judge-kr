import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2010-12-09 선고 2010두15452 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-12-09_2010두15452.md` (sha256 `fa4e467be06a7740…`).
문장 대장: `docs/pit88/ledger/2010두15452.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2010Du15452

namespace I1

/-!
## 쟁점 2010두15452-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s16] 원문: "원심의 위와 같은 조치는 옳은 것"

이 판결이 스스로 세운 법리로 증명함: obstacle, onerous_examples
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 건물" -/
  f1 : w.asset = some .realEstate
  /-- [s15] 원문: "이 사건 건물 시가 상당의 보상금 지급이 포함된 이 사건 약정에 의하여, 공익사업의 사업시행자인 경기지방공사는 위 건물에 대한 소유권이전등기청구권가등기를 경료함과 아울러 위 건물을 철거할 수 있게 되었고" -/
  f2 : w.form = some .obstacleCompensation

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  exact ⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .obstacleCompensation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2010Du15452
