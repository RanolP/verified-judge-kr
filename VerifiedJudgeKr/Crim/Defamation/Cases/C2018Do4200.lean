import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2018-06-15 선고 2018도4200 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2018-06-15_2018도4200.md` (sha256 `ce9764c3ede81642…`).
문장 대장: `docs/defamation/ledger/2018도4200.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2018Do4200

namespace I1

/-!
## 쟁점 2018도4200-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s28] 원문: "따라서 원심판단에는 명예훼손죄에서의 고의와 공연성 또는 전파가능성에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 명예훼손의 고의 부정(s23) 하나가 곧 결론이다. s25는 전파위험의 인식·용인(주관)에 관한 판단이라 객관 요건 ¬spreadLikely로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "공소외인을 불러 단둘이 이야기를 하였던 점" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "피고인에게 명예훼손의 고의를 인정하기 어렵다" -/
  a1 : ¬ w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    intent := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2018Do4200
