import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2020-01-30 선고 2016도21547 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2020-01-30_2016도21547.md` (sha256 `bc5c17eb8691028b…`).
문장 대장: `docs/defamation/ledger/2016도21547.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do21547

namespace I1

/-!
## 쟁점 2016도21547-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s29] 원문: "이러한 원심판결에는 명예훼손죄에서의 공연성에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: publicity_spread
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "피고인은 공소외 1, 공소외 2와 단둘이 있는 가운데 발언하였고" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "피고인의 발언이 전파가능성이 있었다거나 피고인에게 전파가능성에 대한 인식과 그 위험을 용인하는 의사가 있었다고 보기 어렵다" -/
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

end VJK.Crim.DefamationLedger.Cases.C2016Do21547
