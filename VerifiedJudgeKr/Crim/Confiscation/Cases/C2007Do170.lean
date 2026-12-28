import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2007-02-23 선고 2007도170 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_2007-02-23_2007도170.md` (sha256 `e65e4480cb406ed8…`).
문장 대장: `docs/confisc48/ledger/2007도170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2007Do170

namespace I1

/-!
## 쟁점 2007도170-1 — 보정용

법원의 결론: 명한 추징이 옳다(요건과 금액)
[s12] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 받은 금액(total), 공범의 수와 각자의 몫을 알 수 없다는 사실(split), 명한 추징액(ordered)을 말하는 구절이 없다. 평등하게 추징한다는 일반 법리(s11)와 원심이 같은 취지라는 판단(s12)만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "제116조" -/
  f1 : w.basis = .attorney116
  /-- [s9] 원문: "이 사건 범죄사실에 대하여 피고인을 유죄로 인정한 원심의 조치는 정당한 것으로 수긍이 가고" -/
  f2 : w.crimeFact = some .convicted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C2007Do170
