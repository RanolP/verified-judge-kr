import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2007-05-10 선고 2006도8738 (사기·부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2007-05-10_2006도8738.md` (sha256 `bc532ff2c8e5ca69…`).
문장 대장: `docs/badcheck2/ledger/2006도8738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2006Do8738

namespace I1

/-!
## 쟁점 2006도8738-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s17] 원문: "이 부분 공소사실을 무죄로 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: issue_is_delivery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "부정수표단속법 제2조 제1항" -/
  f1 : w.charge = .illegal
  /-- [s15] 원문: "이 사건 수표를 건네받아 그 액면금을 증액함과 아울러 발행일자를 고쳤다" -/
  f2 : w.act = some .corrected

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_issued w (Or.inr hf.f1) (by simp [Issued, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .illegal
    act := some .corrected }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2006Do8738
