import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-02-08 선고 2006도4486 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2007-02-08_2006도4486.md` (sha256 `2ddbe163bb8e334d…`).
문장 대장: `docs/defamation/ledger/2006도4486.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do4486

namespace I1

/-!
## 쟁점 2006도4486-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s18] 원문: "앞서 본 법리에 비추어 볼 때 이와 같은 취지의 원심판결은 정당하고, 거기에 상고이유에서 주장하는 바와 같이 사회적으로 허용된 종교 비판 행위에 관한 법리오해나 채증법칙 위반 등의 위법이 없다."

**미증명** (no_facts): 종교의 자유 한계를 판단한 문장만 있고 사실 적시·특정·저하 내용·고의·공공의 이익 판단이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고인이 배포한 전단지" -/
  f1 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "종교적 자유의 한계를 벗어난 행위로서 위법성이 인정" -/
  a1 : ¬ w.socialNormOk

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .printed
    socialNormOk := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do4486
