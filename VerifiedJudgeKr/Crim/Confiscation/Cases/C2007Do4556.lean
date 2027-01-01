import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2007-07-26 선고 2007도4556 (석유및석유대체연료사업법위반)

원문: precedent-kr `형사/대법원/대법원_2007-07-26_2007도4556.md` (sha256 `083e449b517b32f4…`).
문장 대장: `docs/confisc48/ledger/2007도4556.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do4556

namespace I1

/-!
## 쟁점 2007도4556-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s10] 원문: "제1심이 선고하였던 몰수형도 선고하지 아니한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: adjunct_no_guilt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 공소사실이 확정판결이 있는 경우에 해당한다는 이유로 피고인에 대해 벌금 300만 원 및 몰수형을 선고한 제1심판결을 파기하여 피고인에 대하여 면소를 선고하면서" -/
  f1 : w.crimeFact = some .menso

theorem holding (w : World) (hf : Findings w) : ¬ w.mensoSpecial → ¬ Confiscable w := by
  intro hs
  apply not_confiscable_of_nexus
  simp [NexusOk, hf.f1, hs]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crimeFact := some .menso }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2007Do4556
