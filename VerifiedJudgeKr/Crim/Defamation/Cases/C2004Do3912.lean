import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2004-10-15 선고 2004도3912 (명예훼손·집회및시위에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2004-10-15_2004도3912.md` (sha256 `9d5b7ea452b90163…`).
문장 대장: `docs/defamation/ledger/2004도3912.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2004Do3912

namespace I1

/-!
## 쟁점 2004도3912-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s10] 원문: "원심이 같은 취지에서 피고인에 대한 명예훼손의 공소사실을 유죄로 인정한 것은 수긍이 되고"

**미증명** (no_facts): 사실 적시·특정·저하 내용·고의를 따로 말하는 구절이 없다(공공의 이익과 정당행위만 판단했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "불특정다수의 행인을 상대로 소리치면서" -/
  f1 : w.reach = some .public
  /-- [s9] 원문: "현수막과 피켓을 들고 확성기를 사용하여" -/
  f2 : w.medium = some .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "공공의 이익을 위하여 사실을 적시한 것으로 볼 수는 없다" -/
  a1 : ¬ w.publicInterest
  /-- [s11] 원문: "수단과 방법에 있어서의 정당성도 없다" -/
  a2 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .public
    medium := some .other
    publicInterest := False
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2004Do3912
