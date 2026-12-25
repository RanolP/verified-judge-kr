import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2007-12-14 선고 2006도2074 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2007-12-14_2006도2074.md` (sha256 `2d06e2b974d9a3e0…`).
문장 대장: `docs/defamation/ledger/2006도2074.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2006Do2074

namespace I1

/-!
## 쟁점 2006도2074-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s29] 원문: "그럼에도 불구하고, 원심은 이와 다른 견해에서 피고인에 대한 이 사건 범죄사실을 유죄로 인정하고 말았으니, 원심판결에는 명예훼손죄에 관한 법리를 오해하였거나 필요한 심리를 다하지 아니한 채 채증법칙에 위반하여 사실을 오인함으로써 판결에 영향을 미친 위법이 있다고 할 것이다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조 조각은 진실(또는 상당한 이유)·공공의 이익 판단만으로 닫힌다. 일부 의견 표명 부분은 법원이 사실 부분과 나누지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "피고인이 배포한 유인물의 기재" -/
  f1 : w.medium = some .printed

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "대체로 진실에 부합하는 것" -/
  a1 : w.mainPartTrue
  /-- [s28] 원문: "진실하다고 믿을 만한 상당한 이유가 있었다" -/
  a2 : w.beliefReason
  /-- [s28] 원문: "객관적으로 공공의 이익에 관한 것" -/
  a3 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medium := some .printed
    mainPartTrue := True
    beliefReason := True
    publicInterest := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2006Do2074
