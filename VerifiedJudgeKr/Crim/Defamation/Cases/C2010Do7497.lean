import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2011-09-08 선고 2010도7497 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2011-09-08_2010도7497.md` (sha256 `a755ce2bd36d633a…`).
문장 대장: `docs/defamation/ledger/2010도7497.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2010Do7497

namespace I1

/-!
## 쟁점 2010도7497-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s26] 원문: "공연성이 없다고 할 것이다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 현장에는 피고인과 피해자의 어머니인 공소외 1 이외에 공소외 2와 공소외 5가 있었을 뿐인데" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "불특정 또는 다수인에게 전파될 가능성이 있다고 보기도 어려우므로" -/
  a1 : ¬ w.spreadLikely

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ G307Fact w ∧ ¬ G307False w := by
  simp [G307Fact, Base, Core, Public, Eligible, Justified, G307False, False_, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2010Do7497
