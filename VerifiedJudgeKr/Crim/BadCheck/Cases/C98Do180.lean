import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1998-03-10 선고 98도180 (부정수표단속법위반·사기)

원문: precedent-kr `형사/대법원/대법원_1998-03-10_98도180.md` (sha256 `7c9763523e66822a…`).
문장 대장: `docs/badcheck2/ledger/98도180.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C98Do180

namespace I1

/-!
## 쟁점 98도180-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "법리를 오해하여 심리를 다하지 않은 위법이 있다고 할 것이어서"

**미증명** (court_undetermined): 액면금이 정당한 보충권의 범위 안에서 보충된 것인지 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 180,000,000원의 수표" -/
  f1 : w.amount = some 180000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    amount := some 180000000 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C98Do180
